import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../widgets/checkout_steps.dart';
import '../widgets/primary_button.dart';
import '../widgets/summary_row.dart';
import 'home_page.dart';
import 'order_tracking_page.dart';

class OrderConfirmedPage extends StatelessWidget {
  final double total;
  final String payment;
  final bool isPaid;

  const OrderConfirmedPage({
    super.key,
    required this.total,
    required this.payment,
    required this.isPaid,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            children: [
              const CheckoutSteps(currentStep: 3),
              const SizedBox(height: 12),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        checkIcon(),
                        const SizedBox(height: 22),
                        const Text(
                          'Commande confirmée !',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.black,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const SizedBox(
                          width: 300,
                          child: Text(
                            'Merci Rayen ! Votre commande a bien été enregistrée. Un email de confirmation vous a été envoyé.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.grey,
                              fontSize: 15,
                              height: 1.45,
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        summary(),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                text: 'Suivre ma commande',
                icon: Icons.local_shipping_outlined,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const OrderTrackingPage(order: shippedOrder),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                text: 'Continuer mes achats',
                color: AppColors.white,
                textColor: AppColors.black,
                borderColor: AppColors.border,
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const HomePage()),
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget checkIcon() {
    return Container(
      width: 140,
      height: 140,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.veryLightGreen,
        shape: BoxShape.circle,
      ),
      child: Container(
        width: 92,
        height: 92,
        decoration: const BoxDecoration(
          color: AppColors.green,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check, size: 48, color: AppColors.white),
      ),
    );
  }

  Widget summary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          SummaryRow(label: 'N° de commande', value: shippedOrder.number),
          const SizedBox(height: 12),
          const SummaryRow(label: 'Date', value: '17 oct. 2026 · 10:42'),
          const SizedBox(height: 12),
          SummaryRow(label: 'Paiement', value: payment),
          const SizedBox(height: 12),
          const SummaryRow(
            label: 'Livraison estimée',
            value: 'Lun. 20 oct.',
            valueColor: AppColors.green,
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: AppColors.divider),
          const SizedBox(height: 12),
          SummaryRow(
            label: isPaid ? 'Total payé' : 'Total à payer',
            value: formatPrice(total),
            isTotal: true,
          ),
        ],
      ),
    );
  }
}
