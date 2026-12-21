import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/address.dart';
import '../widgets/default_badge.dart';
import '../widgets/page_header.dart';
import '../widgets/primary_button.dart';

class AddressesPage extends StatelessWidget {
  const AddressesPage({super.key});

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
                    const PageHeader(title: 'Mes adresses'),
                    const SizedBox(height: 14),
                    map(),
                    const SizedBox(height: 14),
                    addressCard(homeAddress),
                    const SizedBox(height: 14),
                    addressCard(workAddress),
                    const SizedBox(height: 14),
                    addressCard(familyAddress),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: PrimaryButton(
                text: 'Ajouter une adresse',
                icon: Icons.add,
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fausse carte dessinée avec des formes simples
  Widget map() {
    return Container(
      height: 130,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFE3EBE4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned(
            left: -20,
            right: -20,
            top: 48,
            child: Transform.rotate(
              angle: -0.14,
              child: Container(height: 14, color: AppColors.white),
            ),
          ),
          Positioned(
            top: -20,
            bottom: -20,
            left: 150,
            child: Transform.rotate(
              angle: 0.24,
              child: Container(width: 12, color: AppColors.white),
            ),
          ),
          Positioned(
            right: 30,
            top: 18,
            child: mapBlock(70, 44, const Color(0xFFCFE0D6)),
          ),
          Positioned(
            left: 30,
            bottom: 16,
            child: mapBlock(90, 36, const Color(0xFFBFD7EA)),
          ),
          Positioned(
            left: 160,
            top: 30,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.green,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.green.withValues(alpha: 0.18),
                    spreadRadius: 8,
                  ),
                ],
              ),
              child: const Icon(
                Icons.location_on_outlined,
                size: 22,
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget mapBlock(double width, double height, Color color) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Widget addressCard(Address address) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: address.isDefault ? AppColors.green : AppColors.divider,
          width: address.isDefault ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.veryLightGreen,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(address.icon, size: 20, color: AppColors.green),
              ),
              const SizedBox(width: 12),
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
              const Spacer(),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.softGrey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.edit_outlined,
                  size: 16,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.only(left: 52),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  address.contact,
                  style: const TextStyle(
                    color: AppColors.darkGrey,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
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
        ],
      ),
    );
  }
}
