import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

// Petite étiquette de l'adresse par défaut.
class DefaultBadge extends StatelessWidget {
  const DefaultBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.veryLightGreen,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        'Par défaut',
        style: TextStyle(
          color: AppColors.darkGreen,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
