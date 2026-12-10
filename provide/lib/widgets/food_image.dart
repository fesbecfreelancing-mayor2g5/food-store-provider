import 'package:flutter/material.dart';

import '../app_colors.dart';

// Shows a food picture. If the file is missing, shows an icon instead,
// so the app never crashes because of a missing image.
class FoodImage extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;

  const FoodImage({super.key, required this.path, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: AppColors.field,
          child: const Center(
            child: Icon(Icons.fastfood, color: AppColors.accentSoft),
          ),
        );
      },
    );
  }
}
