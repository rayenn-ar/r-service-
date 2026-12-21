import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/address.dart';
import '../models/product.dart';
import '../widgets/bottom_panel.dart';
import '../widgets/checkout_steps.dart';
import '../widgets/default_badge.dart';
import '../widgets/page_header.dart';
import '../widgets/primary_button.dart';
import '../widgets/radio_dot.dart';
import 'addresses_page.dart';
import 'payment_page.dart';

const double standardDeliveryPrice = 7;
const double expressDeliveryPrice = 12;

class DeliveryPage extends StatefulWidget {
  // Montant du panier sans la livraison
  final double amount;
  final int articleCount;

  const DeliveryPage({
    super.key,
    required this.amount,
    required this.articleCount,
  });

  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
  Address selectedAddress = homeAddress;
  bool isExpress = false;

  @override
  Widget build(BuildContext context) {
    final total =
        widget.amount +
        (isExpress ? expressDeliveryPrice : standardDeliveryPrice);

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: BottomPanel(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            totalRow(total),
            const SizedBox(height: 12),
            PrimaryButton(
              text: 'Continuer vers le paiement',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PaymentPage(
                      total: total,
                      articleCount: widget.articleCount,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PageHeader(title: 'Livraison'),
              const SizedBox(height: 18),
              const CheckoutSteps(currentStep: 1),
              const SizedBox(height: 18),
              addressTitle(),
              const SizedBox(height: 12),
              addressCard(homeAddress),
              const SizedBox(height: 10),
              addressCard(workAddress),
              const SizedBox(height: 18),
              sectionTitle('Mode de livraison'),
              const SizedBox(height: 12),
              deliveryMode(
                title: 'Standard',
                text: 'Livraison en 2 à 4 jours ouvrés',
                price: standardDeliveryPrice,
                icon: Icons.local_shipping_outlined,
                isSelected: !isExpress,
                onTap: () {
                  setState(() {
                    isExpress = false;
                  });
                },
              ),
              const SizedBox(height: 10),
              deliveryMode(
                title: 'Express',
                text: 'Livraison en 24 h (Grand Tunis)',
                price: expressDeliveryPrice,
                icon: Icons.access_time,
                isSelected: isExpress,
                onTap: () {
                  setState(() {
                    isExpress = true;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget addressTitle() {
    return Row(
      children: [
        Expanded(child: sectionTitle('Adresse de livraison')),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AddressesPage()),
            );
          },
          child: const Text(
            '+ Ajouter',
            style: TextStyle(
              color: AppColors.green,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.black,
        fontSize: 16,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  Widget addressCard(Address address) {
    final isSelected = address == selectedAddress;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedAddress = address;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppColors.green : AppColors.divider,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.veryLightGreen
                    : AppColors.softGrey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                address.icon,
                size: 20,
                color: isSelected ? AppColors.green : AppColors.grey,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        address.name,
                        style: const TextStyle(
                          color: AppColors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (address.isDefault) ...[
                        const SizedBox(width: 8),
                        const DefaultBadge(),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    address.contact,
                    style: const TextStyle(
                      color: AppColors.darkGrey,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${address.street}\n${address.city}',
                    style: const TextStyle(
                      color: AppColors.grey,
                      fontSize: 13,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            RadioDot(isSelected: isSelected),
          ],
        ),
      ),
    );
  }

  Widget deliveryMode({
    required String title,
    required String text,
    required double price,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.green : AppColors.divider,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            RadioDot(isSelected: isSelected),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    text,
                    style: const TextStyle(color: AppColors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(icon, size: 18, color: AppColors.grey),
            const SizedBox(width: 8),
            Text(
              formatPrice(price),
              style: const TextStyle(
                color: AppColors.black,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget totalRow(double total) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Total à payer',
            style: TextStyle(color: AppColors.grey, fontSize: 14),
          ),
        ),
        Text(
          formatPrice(total),
          style: const TextStyle(
            color: AppColors.black,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
