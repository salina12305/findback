import 'package:flutter/material.dart';

class ItemPhotoWidget extends StatelessWidget {
  const ItemPhotoWidget({
    super.key,
    required this.imagePath,
    this.height,
    this.width,
    this.fit,
    this.borderRadius = 12,
  });

  final String imagePath;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(imagePath, height: height, width: width, fit: fit),
    );
  }
}
