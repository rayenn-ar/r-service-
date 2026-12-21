import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/product.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/product_card.dart';
import 'categories_page.dart';
import 'notifications_page.dart';
import 'product_list_page.dart';
import 'search_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const BottomNav(currentIndex: 0),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header(context),
              const SizedBox(height: 18),
              searchBar(context),
              const SizedBox(height: 18),
              offerBanner(context),
              const SizedBox(height: 18),
              sectionTitle('Catégories', () {
                openPage(context, const CategoriesPage());
              }),
              const SizedBox(height: 12),
              categories(context),
              const SizedBox(height: 18),
              sectionTitle('Populaires', () {
                openPage(
                  context,
                  const ProductListPage(category: 'Populaires'),
                );
              }),
              const SizedBox(height: 12),
              products(),
            ],
          ),
        ),
      ),
    );
  }

  void openPage(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  Widget header(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [SizedBox(width: 4)]),
              SizedBox(height: 3),
              Text(
                'Bonjour ! ',
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NotificationsPage(),
              ),
            );
          },
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(
                  Icons.notifications_none,
                  size: 20,
                  color: AppColors.black,
                ),
                // Point rouge : nouvelle notification
                Positioned(
                  top: 10,
                  right: 11,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget searchBar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchPage()),
              );
            },
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, size: 18, color: AppColors.grey),
                  SizedBox(width: 10),
                  Text(
                    'Rechercher un produit...',
                    style: TextStyle(color: AppColors.mediumGrey, fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.black,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.filter_list,
            size: 20,
            color: AppColors.white,
          ),
        ),
      ],
    );
  }

  Widget offerBanner(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -30,
            right: -40,
            child: Container(
              width: 170,
              height: 170,
              decoration: const BoxDecoration(
                color: AppColors.darkGreen,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'OFFRE DE LA SEMAINE',
                        style: TextStyle(
                          color: AppColors.lightOrange,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '−30 % sur\nl’électronique',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Jusqu’au 31 octobre',
                        style: TextStyle(
                          color: AppColors.lightGreenText,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 36,
                        child: ElevatedButton(
                          onPressed: () {
                            openPage(
                              context,
                              const ProductListPage(category: 'Électronique'),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.orange,
                            foregroundColor: AppColors.black,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'J’en profite',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 104,
                  height: 104,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(
                    Icons.headphones_outlined,
                    size: 56,
                    color: AppColors.green,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(String title, VoidCallback onSeeAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.black,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        GestureDetector(
          onTap: onSeeAll,
          child: const Text(
            'Tout voir',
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

  Widget categories(BuildContext context) {
    return Row(
      children: [
        category(
          context,
          Icons.smartphone,
          'Électronique',
          AppColors.green,
          AppColors.veryLightGreen,
        ),
        const SizedBox(width: 6),
        category(
          context,
          Icons.checkroom,
          'Mode',
          AppColors.blue,
          AppColors.veryLightBlue,
        ),
        const SizedBox(width: 6),
        category(
          context,
          Icons.chair_outlined,
          'Maison',
          AppColors.brown,
          AppColors.veryLightOrange,
        ),
        const SizedBox(width: 6),
        category(
          context,
          Icons.brush_outlined,
          'Beauté',
          AppColors.pink,
          AppColors.veryLightPink,
        ),
        const SizedBox(width: 6),
        category(
          context,
          Icons.sports_basketball_outlined,
          'Sport',
          AppColors.darkGrey,
          AppColors.veryLightGrey,
        ),
      ],
    );
  }

  Widget category(
    BuildContext context,
    IconData icon,
    String name,
    Color color,
    Color background,
  ) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => openPage(context, ProductListPage(category: name)),
        child: Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(icon, size: 24, color: color),
            ),
            const SizedBox(height: 8),
            // Réduit un peu le texte s'il est trop long pour la colonne
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                name,
                style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget products() {
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 244,
      ),
      children: const [
        ProductCard(product: earbuds),
        ProductCard(product: sneakers, isFavorite: true),
        ProductCard(product: perfume),
        ProductCard(product: watch),
      ],
    );
  }
}
