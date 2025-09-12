import 'package:flutter/material.dart';
import 'package:lamastore/core/themes/text_styles.dart';

class SliderDots extends StatelessWidget {
  final int currentIndex;

  const SliderDots({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        3,
        (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            '.',
            style: currentIndex == index
                ? AppTextStyles.text45RegularMainColor
                : AppTextStyles.text45RegularGrey,
          ),
        ),
      ),
    );
  }
}
