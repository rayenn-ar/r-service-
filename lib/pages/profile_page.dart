import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../widgets/bottom_nav.dart';
import 'addresses_page.dart';
import 'login_page.dart';
import 'notifications_page.dart';
import 'orders_page.dart';
import 'payment_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const BottomNav(currentIndex: 3),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Profil',
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              userCard(),
              const SizedBox(height: 16),
              menuCard([
                menuItem(
                  icon: Icons.inventory_2_outlined,
                  title: 'Mes commandes',
                  value: '2 en cours',
                  onTap: () => openPage(context, const OrdersPage()),
                ),
                menuItem(
                  icon: Icons.location_on_outlined,
                  title: 'Mes adresses',
                  onTap: () => openPage(context, const AddressesPage()),
                ),
                menuItem(
                  icon: Icons.credit_card,
                  title: 'Moyens de paiement',
                  onTap: () => openPage(context, const PaymentPage()),
                ),
              ]),
              const SizedBox(height: 16),
              menuCard([
                menuItem(
                  icon: Icons.notifications_none,
                  title: 'Notifications',
                  onTap: () => openPage(context, const NotificationsPage()),
                ),
                menuItem(
                  icon: Icons.language,
                  title: 'Langue',
                  value: 'Français',
                  onTap: () {},
                ),
                menuItem(
                  icon: Icons.help_outline,
                  title: 'Aide & support',
                  onTap: () {},
                ),
                menuItem(
                  icon: Icons.logout,
                  title: 'Se déconnecter',
                  isLogout: true,
                  onTap: () {
                    // Vide toutes les pages et revient à la Connexion
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                      (route) => false,
                    );
                  },
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  void openPage(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  Widget userCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.green,
                  shape: BoxShape.circle,
                ),
                child: const Text(
                  'R',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Rayen Ayari',
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'rayen@exemple.com',
                      style: TextStyle(color: AppColors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.softGrey,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.edit_outlined,
                  size: 18,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                stat('12', 'Commandes'),
                Container(width: 1, height: 44, color: AppColors.divider),
                stat('5', 'Favoris'),
                Container(width: 1, height: 44, color: AppColors.divider),
                stat('7', 'Avis'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget stat(String number, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              color: AppColors.black,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(color: AppColors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget menuCard(List<Widget> items) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(children: items),
    );
  }

  Widget menuItem({
    required IconData icon,
    required String title,
    String? value,
    bool isLogout = false,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: isLogout ? AppColors.veryLightRed : AppColors.softGrey,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                icon,
                size: 19,
                color: isLogout ? AppColors.darkRed : AppColors.green,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: isLogout ? AppColors.darkRed : AppColors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (value != null) ...[
              Text(
                value,
                style: const TextStyle(color: AppColors.grey, fontSize: 13),
              ),
              const SizedBox(width: 12),
            ],
            if (!isLogout)
              const Icon(
                Icons.chevron_right,
                size: 18,
                color: AppColors.mediumGrey,
              ),
          ],
        ),
      ),
    );
  }
}
