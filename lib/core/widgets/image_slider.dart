import 'package:flutter/material.dart';

class ImageSlider extends StatelessWidget {
  final List<String> images;
  final double height;
  final double width;
  final void Function(int)? onPageChanged;
  const ImageSlider({
    super.key,
    required this.images,
    required this.height,
    required this.width,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: PageView.builder(
        itemCount: images.length,
        onPageChanged: onPageChanged,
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
