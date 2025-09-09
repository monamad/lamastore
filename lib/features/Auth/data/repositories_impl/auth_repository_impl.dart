import 'package:lamastore/core/networking/models/auth_exceptions.dart';
import 'package:lamastore/core/networking/models/service_result.dart';
import 'package:lamastore/core/networking/services/email_password_sign_in_service.dart';
import 'package:lamastore/core/networking/services/google_sign_up_service.dart';
import 'package:lamastore/core/networking/services/user_auth_service.dart';
import 'package:lamastore/features/Auth/domain/entity/user_entity.dart';
import 'package:lamastore/features/Auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final GoogleSignUpService _googleAuthService;
  final EmailPasswordSignInService _emailPasswordSignInService;
  final UserAuthService _authService;
  AuthRepositoryImpl(
    this._googleAuthService,
    this._emailPasswordSignInService,
    this._authService,
  );

  @override
  Future<ServiceResult<UserEntity>> signInWithGoogle() async {
    try {
      final userCredential = await _googleAuthService.signInWithGoogle();
      if (userCredential == null) {
        return ServiceResult.failure(message: 'Sign in was cancelled');
      }
      final user = userCredential;

      return ServiceResult.success(
        data: UserEntity(
          isVerified: true,
          uid: user.uid,
          email: user.email ?? '',
          name: user.displayName!,
        ),
      );
    } catch (e) {
      // Use our error handler for better user messages
      final errorMessage = AuthExceptionHandler.getErrorMessage(e);
      return ServiceResult.failure(message: errorMessage);
    }
  }

  @override
  Future<ServiceResult<UserEntity>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final user = await _emailPasswordSignInService.signInWithEmailAndPassword(
        email,
        password,
      );

      final isVerified = await _emailPasswordSignInService.isVerified();

      return ServiceResult.success(
        data: UserEntity(
          isVerified: isVerified,
          uid: user.uid,
          email: user.email ?? '',
          name: user.displayName!,
        ),
      );
    } catch (e) {
      // Use our error handler for better user messages
      final errorMessage = AuthExceptionHandler.getErrorMessage(e);
      return ServiceResult.failure(message: errorMessage);
    }
  }

  @override
  Future<ServiceResult<UserEntity>> signUpWithEmailAndPassword(
    String name,
    String email,
    String password,
  ) async {
    try {
      final user = await _emailPasswordSignInService.signUpWithEmailAndPassword(
        name,
        email,
        password,
      );
      await _emailPasswordSignInService.sendEmailVerification();
      return ServiceResult.success(
        data: UserEntity(
          isVerified: false,
          uid: user.uid,
          email: user.email ?? '',
          name: name,
        ),
      );
    } catch (e) {
      print(e);
      // Use our error handler for better user messages
      final errorMessage = AuthExceptionHandler.getErrorMessage(e);
      return ServiceResult.failure(message: errorMessage);
    }
  }

  @override
  Future<ServiceResult<void>> signOut() async {
    try {
      await _authService.signOut();
      return ServiceResult.success(data: null);
    } catch (e) {
      // Use our error handler for better user messages
      final errorMessage = AuthExceptionHandler.getErrorMessage(e);
      return ServiceResult.failure(message: errorMessage);
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    try {
      await _emailPasswordSignInService.sendEmailVerification();
    } catch (e) {
      //need solution
      rethrow;
    }
  }

  @override
  Future<bool> isVerified() async {
    try {
      bool x = await _emailPasswordSignInService.isVerified();

      print(x);
      return x;
    } catch (e) {
      print('ssssss');
      print(e);
      return false;
    }
  }

  @override
  String get email {
    final user = _authService.currentUser;
    return user?.email ?? '';
  }
}
