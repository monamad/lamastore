import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lamastore/core/networking/models/service_result.dart';
import 'package:lamastore/features/Auth/domain/repositories/auth_repository.dart';
import 'package:lamastore/features/Auth/domain/use_case/email_password_sign_in_usecase.dart';
import 'package:lamastore/features/Auth/domain/use_case/email_password_sign_up_usecase.dart';
import 'package:lamastore/features/Auth/domain/use_case/sign_in_with_google_usecase.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  AuthCubit(this.authRepository) : super(AuthInitial());

  void login() async {
    if (!formKey.currentState!.validate()) return;
    emit(AuthLoading());
    final result = await EmailPasswordSignInUseCase(
      authRepository,
    ).execute(emailController.text, passwordController.text);
    result.when(
      success: (user) {
        if (user.isVerified) {
          emit(AuthSuccess());
        } else {
          emit(NeedVerification());
        }
      },
      failure: (message) {
        emit(AuthFailure(message));
      },
    );
  }

  void register() async {
    if (!formKey.currentState!.validate()) return;
    emit(AuthLoading());
    print(usernameController.text);
    final result = await EmailPasswordSignUpUseCase(authRepository).execute(
      emailController.text,
      passwordController.text,
      usernameController.text,
    );

    result.when(
      success: (user) {
        if (user.isVerified) {
          emit(AuthSuccess());
        } else {
          emit(NeedVerification());
        }
      },
      failure: (message) {
        emit(AuthFailure(message));
      },
    );
  }

  void sendEmailVerification() {
    authRepository.sendEmailVerification();
  }

  void isVerified() async {
    emit(AuthLoading());
    final isUserVerified = await authRepository.isVerified();
    if (isUserVerified) {
      emit(AuthSuccess());
    } else {
      emit(
        VerificationFailed('Email not verified yet. Please verify your email.'),
      );
      print('not verified');
    }
  }

  void signUnWithGoogle() async {
    emit(AuthLoading());

    final ServiceResult user = await SignInWithGoogleUseCase(
      authRepository,
    ).execute();
    user.when(
      success: (data) {
        emit(AuthSuccess());
      },
      failure: (message) {
        emit(AuthFailure(message));
      },
    );
  }

  void resetState() {
    emit(AuthInitial());
  }

  String get email => authRepository.email;
  void destroy() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}
