import 'package:flutter/material.dart';
import 'package:lamastore/core/themes/text_styles.dart';

class GoogleSignUpButton extends StatelessWidget {
  final VoidCallback ontaped;
  const GoogleSignUpButton({super.key, required this.ontaped});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(118),
      onTap: () => ontaped(),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(118),
          border: Border.all(color: Colors.grey, width: .20),
        ),

        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Image.asset('assets/images/google.png', height: 20),
            Text(
              '  Sign Up with Google',
              style: AppTextStyles.text16RegularBlack,
            ),
            SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
