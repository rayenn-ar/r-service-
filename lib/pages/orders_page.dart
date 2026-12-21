import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../widgets/page_header.dart';
import 'order_tracking_page.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  int selectedTab = 0;

  // Commandes de chaque onglet : en cours, livrées, annulées
  final List<List<Order>> ordersByTab = [
    [shippedOrder, preparingOrder],
    [deliveredOrder],
    [],
  ];

  @override
  Widget build(BuildContext context) {
    final orders = ordersByTab[selectedTab];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            children: [
              const PageHeader(title: 'Mes commandes'),
              const SizedBox(height: 16),
              tabs(),
              const SizedBox(height: 16),
              if (orders.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 40),
                  child: Text(
                    'Aucune commande ici pour le moment.',
                    style: TextStyle(color: AppColors.grey, fontSize: 15),
                  ),
                ),
              for (final order in orders) ...[
                orderCard(order),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget tabs() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.tabsBackground,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          tab(0, 'En cours'),
          const SizedBox(width: 4),
          tab(1, 'Livrées'),
          const SizedBox(width: 4),
          tab(2, 'Annulées'),
        ],
      ),
    );
  }

  Widget tab(int index, String label) {
    final isSelected = index == selectedTab;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: Container(
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.white : null,
            borderRadius: BorderRadius.circular(11),
            boxShadow: [
              if (isSelected)
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
            ],
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? AppColors.black : AppColors.grey,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget orderCard(Order order) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OrderTrackingPage(order: order),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    order.number,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                statusBadge(order),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.veryLightGreen,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.inventory_2_outlined,
                    size: 22,
                    color: AppColors.green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.articles,
                        style: const TextStyle(
                          color: AppColors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        order.dates,
                        style: const TextStyle(
                          color: AppColors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  formatPrice(order.total),
                  style: const TextStyle(
                    color: AppColors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget statusBadge(Order order) {
    // Orange pendant la préparation, vert ensuite
    final isPreparing = order.currentStep < 2;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isPreparing
            ? AppColors.veryLightOrange
            : AppColors.veryLightGreen,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        order.status,
        style: TextStyle(
          color: isPreparing ? AppColors.darkBrown : AppColors.darkGreen,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
