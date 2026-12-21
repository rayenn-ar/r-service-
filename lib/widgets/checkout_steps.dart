import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

// Étapes de la commande. currentStep : 1 Livraison, 2 Paiement, 3 Confirmation
class CheckoutSteps extends StatelessWidget {
  final int currentStep;

  const CheckoutSteps({super.key, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        step(1, 'Livraison'),
        line(1),
        step(2, 'Paiement'),
        line(2),
        step(3, 'Confirmation'),
      ],
    );
  }

  Widget step(int number, String label) {
    final isDone = number < currentStep;
    final isActive = number <= currentStep;

    return SizedBox(
      width: 84,
      child: Column(
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isActive ? AppColors.green : AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: isActive ? AppColors.green : AppColors.border,
                width: 1.5,
              ),
            ),
            child: isDone
                ? const Icon(Icons.check, size: 16, color: AppColors.white)
                : Text(
                    '$number',
                    style: TextStyle(
                      color: isActive ? AppColors.white : AppColors.mediumGrey,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: isActive ? AppColors.black : AppColors.mediumGrey,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget line(int number) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(top: 13),
        color: number < currentStep ? AppColors.green : AppColors.border,
      ),
    );
  }
}
