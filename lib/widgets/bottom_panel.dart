import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

// Zone blanche fixée en bas des pages Détails, Livraison et Paiement.
class BottomPanel extends StatelessWidget {
  final Widget child;

  const BottomPanel({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 20),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
          child: child,
        ),
      ),
    );
  }
}
