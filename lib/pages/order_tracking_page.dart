import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../widgets/page_header.dart';
import '../widgets/primary_button.dart';

class OrderTrackingPage extends StatelessWidget {
  final Order order;

  const OrderTrackingPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: Column(
                  children: [
                    PageHeader(
                      title: 'Suivi de commande',
                      subtitle: order.number,
                    ),
                    const SizedBox(height: 16),
                    deliveryBanner(),
                    const SizedBox(height: 16),
                    timeline(),
                    const SizedBox(height: 16),
                    // Pas encore de livreur avant l'expédition
                    if (order.currentStep >= 2) ...[
                      courierCard(),
                      const SizedBox(height: 16),
                    ],
                    articlesRow(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: PrimaryButton(
                text: 'Contacter le service client',
                icon: Icons.help_outline,
                color: AppColors.white,
                textColor: AppColors.black,
                borderColor: AppColors.border,
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget deliveryBanner() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.darkGreen,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.local_shipping_outlined,
              size: 26,
              color: AppColors.lightOrange,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.isDelivered ? 'Commande livrée' : 'Livraison estimée',
                  style: const TextStyle(
                    color: AppColors.lightGreenText,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  order.deliveryDay,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (!order.isDelivered) ...[
                  const SizedBox(height: 2),
                  const Text(
                    'Entre 9 h et 13 h',
                    style: TextStyle(
                      color: AppColors.lightGreenText,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget timeline() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          timelineStep(0, 'Commande confirmée'),
          timelineStep(1, 'En préparation'),
          timelineStep(2, 'Expédiée'),
          timelineStep(3, 'En cours de livraison'),
          timelineStep(4, 'Livrée'),
        ],
      ),
    );
  }

  Widget timelineStep(int index, String title) {
    final isDone = index < order.currentStep || order.isDelivered;
    final isTodo = index > order.currentStep;
    final isLast = index == 4;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              stepCircle(isDone, isTodo),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    constraints: const BoxConstraints(minHeight: 22),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: isDone ? AppColors.green : AppColors.border,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 2, bottom: isLast ? 0 : 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isTodo ? AppColors.mediumGrey : AppColors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    order.stepDates[index],
                    style: const TextStyle(color: AppColors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget stepCircle(bool isDone, bool isTodo) {
    if (isDone) {
      return Container(
        width: 26,
        height: 26,
        decoration: const BoxDecoration(
          color: AppColors.green,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check, size: 14, color: AppColors.white),
      );
    }

    // Orange pour l'étape en cours, gris pour les suivantes
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: isTodo ? AppColors.border : AppColors.orange,
          width: isTodo ? 2 : 7,
        ),
      ),
    );
  }

  Widget courierCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.veryLightOrange,
              shape: BoxShape.circle,
            ),
            child: const Text(
              'S',
              style: TextStyle(
                color: AppColors.darkBrown,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sami B. · Livreur',
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'N° de suivi RS-TN-88213',
                  style: TextStyle(color: AppColors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.veryLightGreen,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.phone_outlined,
              size: 19,
              color: AppColors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget articlesRow() {
    return Row(
      children: [
        for (final product in order.products) ...[
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: product.backgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(product.icon, size: 22, color: product.iconColor),
          ),
          const SizedBox(width: 8),
        ],
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            order.articles,
            style: const TextStyle(color: AppColors.grey, fontSize: 13),
          ),
        ),
        Text(
          formatPrice(order.total),
          style: const TextStyle(
            color: AppColors.black,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
