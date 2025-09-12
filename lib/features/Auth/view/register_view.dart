import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lamastore/core/routing/routes.dart';
import 'package:lamastore/core/themes/text_styles.dart';
import 'package:lamastore/core/widgets/App_button.dart';
import 'package:lamastore/core/widgets/status_displays.dart';
import 'package:lamastore/features/Auth/logic/cubit/auth_cubit.dart';
import 'package:lamastore/features/Auth/view/widgets/auth_form.dart';
import 'package:lamastore/features/Auth/view/widgets/google_sign_up_button.dart';
import 'package:lamastore/features/Auth/view/widgets/terms_and_conditions.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 30),
                Text('Create Account ', style: AppTextStyles.text22BoldBlack),
                SizedBox(height: 20),
                AuthForm(isLogin: false),

                // Show error messages to user
                BlocListener<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is AuthFailure) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          backgroundColor: Colors.red,
                          behavior: SnackBarBehavior.floating,
                          margin: const EdgeInsets.all(16),
                        ),
                      );
                    } else if (state is NeedVerification) {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        Routes.verificationRoute,
                        (route) => false,
                      );
                    } else if (state is AuthSuccess) {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        Routes.mainLayoutRoute,
                        (route) => false,
                      );
                    }
                  },
                  child: BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      return Column(
                        children: [
                          // Show error in UI as well
                          if (state is AuthFailure)
                            ErrorDisplay(
                              message: state.message,
                              onDismiss: () {
                                context.read<AuthCubit>().resetState();
                              },
                            ),
                          AppButton(
                            text: 'Create Account',
                            isLoading: state is AuthLoading,
                            onPressed: () {
                              context.read<AuthCubit>().register();
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Align(
                  alignment: AlignmentGeometry.topRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        Routes.loginRoute,
                      );
                    },
                    child: Text('Already have an account?'),
                  ),
                ),
                SizedBox(height: 5),
                Opacity(
                  opacity: .3,
                  child: Text(
                    'Or using other methods',
                    style: AppTextStyles.text14boldBlack,
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 26),
                GestureDetector(
                  onTap: () {
                    context.read<AuthCubit>().signUnWithGoogle();
                  },
                  child: GoogleSignUpButton(
                    ontaped: () {
                      context.read<AuthCubit>().signUnWithGoogle();
                    },
                  ),
                ),
                SizedBox(height: 70),
                TermsAndConditions(onTermsTap: () {}, onPrivacyTap: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
