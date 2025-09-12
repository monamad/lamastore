import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lamastore/core/constants.dart';
import 'package:lamastore/core/routing/routes.dart';
import 'package:lamastore/core/widgets/App_button.dart';
import 'package:lamastore/features/Auth/logic/cubit/auth_cubit.dart';

class VerificationView extends StatelessWidget {
  const VerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            Routes.mainLayoutRoute,
            (route) => false,
          );
        } else if (state is VerificationFailed) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              margin: const EdgeInsets.all(16),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,

        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.mail_outline,
                  size: 60,
                  color: Color(Constants.mainColor),
                ),
              ),
              const SizedBox(height: 32),

              // Title
              const Text(
                'Check Your Email',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),

              // Description
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    height: 1.6,
                    fontFamily: 'System',
                  ),
                  children: [
                    const TextSpan(
                      text: 'We\'ve sent a verification link to your email ',
                    ),
                    TextSpan(
                      text: context.read<AuthCubit>().email,
                      style: TextStyle(
                        color: Color(Constants.mainColor),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const TextSpan(
                      text:
                          ' address.\n\nPlease check your inbox (or spam) and click the link to verify your account.',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Verification complete button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: AppButton(
                  isLoading: context.watch<AuthCubit>().state is AuthLoading,
                  text: 'I\'ve Verified My Email',
                  onPressed: () {
                    context.read<AuthCubit>().isVerified();
                  },
                ),
              ),
              const SizedBox(height: 16),

              // Resend email button
              TextButton(
                onPressed: () {
                  context.read<AuthCubit>().sendEmailVerification();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Verification email sent again!'),
                    ),
                  );
                },
                child: Text(
                  'Didn\'t receive the email? Resend',
                  style: TextStyle(
                    color: Color(Constants.mainColor),
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
