import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:lamastore/core/constants.dart';

class TermsAndConditions extends StatelessWidget {
  final VoidCallback onTermsTap;
  final VoidCallback onPrivacyTap;

  const TermsAndConditions({
    super.key,
    required this.onTermsTap,
    required this.onPrivacyTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Center(
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 14,
              height: 1.5,
            ),
            children: [
              const TextSpan(text: "By logging in, you agree to our "),
              TextSpan(
                text: "Terms & Conditions",
                style: const TextStyle(
                  color: Color(Constants.mainColor),
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                ),
                recognizer: TapGestureRecognizer()..onTap = onTermsTap,
              ),
              const TextSpan(text: " and "),
              TextSpan(
                text: "Privacy Policy",
                style: const TextStyle(
                  color: Color(Constants.mainColor),
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                ),
                recognizer: TapGestureRecognizer()..onTap = onPrivacyTap,
              ),
              const TextSpan(text: "."),
            ],
          ),
        ),
      ),
    );
  }
}
