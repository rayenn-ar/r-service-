import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

// Ligne « libellé ... valeur » des récapitulatifs.
class SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;
  final bool isTotal;

  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor = AppColors.black,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: isTotal ? AppColors.black : AppColors.grey,
              fontSize: isTotal ? 17 : 14,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: isTotal ? 17 : 14,
            fontWeight: isTotal ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
