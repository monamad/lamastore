import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lamastore/features/welcome_page/logic/image_index_provider.dart';

class WelcomeImageSlider extends StatelessWidget {
  const WelcomeImageSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> images = [
      'assets/images/welcome_page_images/11.jpg',
      'assets/images/welcome_page_images/22.jpg',
      'assets/images/welcome_page_images/33.jpg',
    ];

    return SizedBox(
      height: 300,
      child: PageView.builder(
        itemCount: images.length,
        onPageChanged: (index) {
          context.read<ImageIndexProvider>().setIndex(index);
        },
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(images[index], fit: BoxFit.cover),
            ),
          );
        },
      ),
    );
  }
}
