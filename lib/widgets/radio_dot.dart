import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

// Rond de sélection : gros contour vert quand il est choisi.
class RadioDot extends StatelessWidget {
  final bool isSelected;

  const RadioDot({super.key, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppColors.green : AppColors.lightGrey,
          width: isSelected ? 6 : 1.5,
        ),
      ),
    );
  }
}
