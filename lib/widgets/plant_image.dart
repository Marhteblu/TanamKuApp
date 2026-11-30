import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class PlantImage extends StatelessWidget {
  final String path;
  final double size;
  final double radius;
  const PlantImage(
      {super.key, required this.path, this.size = 64, this.radius = 14});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: size,
        height: size,
        child: Image.asset(
          path,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: AppColors.mint,
            child: Icon(Icons.local_florist,
                size: size * 0.45, color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}