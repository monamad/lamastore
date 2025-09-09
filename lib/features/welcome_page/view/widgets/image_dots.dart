import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lamastore/features/welcome_page/logic/image_index_provider.dart';
import 'package:lamastore/core/themes/text_styles.dart';

class ImageDots extends StatelessWidget {
  const ImageDots({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ImageIndexProvider>(
      builder: (context, provider, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            3,
            (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                '.',
                style: provider.currentIndex == index
                    ? AppTextStyles.text45RegularMainColor
                    : AppTextStyles.text45RegularGrey,
              ),
            ),
          ),
        );
      },
    );
  }
}
