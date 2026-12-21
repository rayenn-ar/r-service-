import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../widgets/bottom_nav.dart';
import 'product_list_page.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const BottomNav(currentIndex: 1),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Catégories',
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              searchField(),
              const SizedBox(height: 16),
              categoriesGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget searchField() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, size: 18, color: AppColors.grey),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: searchController,
              style: const TextStyle(color: AppColors.black, fontSize: 15),
              decoration: const InputDecoration.collapsed(
                hintText: 'Rechercher une catégorie...',
                hintStyle: TextStyle(color: AppColors.mediumGrey),
              ),
              onChanged: (value) {
                setState(() {});
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget categoriesGrid() {
    final cards = [
      categoryCard(
        Icons.smartphone,
        'Électronique',
        128,
        AppColors.green,
        AppColors.veryLightGreen,
      ),
      categoryCard(
        Icons.woman,
        'Mode femme',
        342,
        AppColors.pink,
        AppColors.veryLightPink,
      ),
      categoryCard(
        Icons.checkroom,
        'Mode homme',
        296,
        AppColors.blue,
        AppColors.veryLightBlue,
      ),
      categoryCard(
        Icons.chair_outlined,
        'Maison & déco',
        187,
        AppColors.brown,
        AppColors.veryLightOrange,
      ),
      categoryCard(
        Icons.brush_outlined,
        'Beauté',
        154,
        AppColors.pink,
        AppColors.veryLightPink,
      ),
      categoryCard(
        Icons.sports_basketball_outlined,
        'Sport',
        96,
        AppColors.green,
        AppColors.veryLightGreen,
      ),
      categoryCard(
        Icons.toys_outlined,
        'Enfants & jouets',
        118,
        AppColors.brown,
        AppColors.veryLightOrange,
      ),
      categoryCard(
        Icons.shopping_basket_outlined,
        'Épicerie fine',
        74,
        AppColors.darkGrey,
        AppColors.veryLightGrey,
      ),
    ];

    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 134,
      ),
      // Les catégories qui ne correspondent pas à la recherche valent null
      children: cards.nonNulls.toList(),
    );
  }

  Widget? categoryCard(
    IconData icon,
    String name,
    int count,
    Color color,
    Color background,
  ) {
    final query = searchController.text.trim().toLowerCase();
    if (!name.toLowerCase().contains(query)) return null;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductListPage(category: name, count: count),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, size: 26, color: color),
            ),
            const SizedBox(height: 12),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.black,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '$count produits',
              style: const TextStyle(color: AppColors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
