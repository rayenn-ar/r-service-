import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/product.dart';
import '../widgets/bottom_nav.dart';
import 'cart_page.dart';
import 'product_details_page.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final favorites = [sneakers, perfume, watch, backpack, coffeeMachine];

  @override
  Widget build(BuildContext context) {
    final promoCount = favorites.where((product) => product.isPromo).length;

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const BottomNav(currentIndex: 2),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header(),
              const SizedBox(height: 16),
              if (promoCount > 0) ...[
                promoBanner(promoCount),
                const SizedBox(height: 16),
              ],
              if (favorites.isEmpty)
                const Text(
                  'Vous n’avez pas encore de favoris.',
                  style: TextStyle(color: AppColors.grey, fontSize: 15),
                ),
              for (final product in favorites) ...[
                favoriteCard(product),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget header() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Mes favoris',
            style: TextStyle(
              color: AppColors.black,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Text(
          favorites.length > 1
              ? '${favorites.length} articles'
              : '${favorites.length} article',
          style: const TextStyle(
            color: AppColors.grey,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget promoBanner(int count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.promoBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.promoBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.orange,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.sell_outlined,
              size: 18,
              color: AppColors.black,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                text: count > 1
                    ? '$count favoris sont en promo'
                    : '1 favori est en promo',
                style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
                children: const [
                  TextSpan(
                    text: ' — profitez-en avant la fin de l’offre.',
                    style: TextStyle(
                      color: AppColors.promoText,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget favoriteCard(Product product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ProductDetailsPage(product: product, isFavorite: true),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: product.backgroundColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(product.icon, size: 40, color: product.iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  nameRow(product),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 12, color: AppColors.orange),
                      const SizedBox(width: 4),
                      Text(
                        '${product.rating} (${product.reviews})',
                        style: const TextStyle(
                          color: AppColors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  priceRow(product),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget nameRow(Product product) {
    return Row(
      children: [
        Expanded(
          child: Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.black,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          // Retire le produit des favoris
          onTap: () {
            setState(() {
              favorites.remove(product);
            });
          },
          child: const Icon(Icons.favorite, size: 18, color: AppColors.red),
        ),
      ],
    );
  }

  Widget priceRow(Product product) {
    return Row(
      children: [
        Expanded(
          // L'ancien prix passe à la ligne sur les petits écrans
          child: Wrap(
            spacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                formatPrice(product.price),
                style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (product.isPromo)
                Text(
                  formatPrice(product.oldPrice!),
                  style: const TextStyle(
                    color: AppColors.mediumGrey,
                    fontSize: 12,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartPage()),
            );
          },
          child: Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.veryLightGreen,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              children: [
                Icon(Icons.add, size: 14, color: AppColors.darkGreen),
                SizedBox(width: 4),
                Text(
                  'Panier',
                  style: TextStyle(
                    color: AppColors.darkGreen,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
