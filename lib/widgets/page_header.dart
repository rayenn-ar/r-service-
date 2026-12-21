import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'round_back_button.dart';

// Haut de page : retour, titre au centre et un bouton optionnel à droite.
class PageHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? action;

  const PageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const RoundBackButton(),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: const TextStyle(
                    color: AppColors.grey,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        // Garde le titre bien centré s'il n'y a pas de bouton
        action ?? const SizedBox(width: 44),
      ],
    );
  }
}
