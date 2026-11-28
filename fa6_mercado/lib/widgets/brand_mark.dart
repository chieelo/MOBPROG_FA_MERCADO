import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

class BrandMark extends StatelessWidget {
  final double size;
  const BrandMark({super.key, this.size = 64});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(size * .28),
      ),
      child: Icon(
        Icons.grid_view_rounded,
        color: Colors.white,
        size: size * .48,
      ),
    );
  }
}
