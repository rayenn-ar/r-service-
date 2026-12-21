import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

// Petit bouton carré utilisé en haut des pages.
class HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;
  final Color backgroundColor;
  final Color borderColor;

  const HeaderIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.color = AppColors.black,
    this.backgroundColor = AppColors.white,
    this.borderColor = AppColors.border,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor),
        ),
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }
}
