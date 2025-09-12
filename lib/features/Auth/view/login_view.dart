import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lamastore/core/themes/text_styles.dart';
import 'package:lamastore/core/routing/routes.dart';
import 'package:lamastore/core/widgets/App_button.dart';
import 'package:lamastore/core/widgets/status_displays.dart';
import 'package:lamastore/features/Auth/logic/cubit/auth_cubit.dart';
import 'package:lamastore/features/Auth/view/widgets/auth_form.dart';
import 'package:lamastore/features/Auth/view/widgets/google_sign_up_button.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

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
                const SizedBox(height: 30),
                Text('Welcome Back', style: AppTextStyles.text22BoldBlack),
                const SizedBox(height: 20),
                AuthForm(isLogin: true),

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
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Please verify your email before logging in.',
                          ),
                          backgroundColor: Colors.orange,
                          behavior: SnackBarBehavior.floating,
                          margin: const EdgeInsets.all(16),
                        ),
                      );
                    } else if (state is AuthSuccess) {
                      // Navigate to home or show success message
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
                            text: 'Login',
                            isLoading: state is AuthLoading,
                            onPressed: () {
                              context.read<AuthCubit>().login();
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 5),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // Reset state when navigating
                      context.read<AuthCubit>().resetState();
                      Navigator.pushReplacementNamed(
                        context,
                        Routes.registerRoute,
                      );
                    },
                    child: const Text('Don\'t have an account?'),
                  ),
                ),
                const SizedBox(height: 5),
                Opacity(
                  opacity: .4,
                  child: Text(
                    'Or using other methods',
                    style: AppTextStyles.text14boldBlack,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 26),
                GoogleSignUpButton(
                  ontaped: context.read<AuthCubit>().signUnWithGoogle,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
