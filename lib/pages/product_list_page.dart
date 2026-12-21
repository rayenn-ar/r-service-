import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/product.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/header_icon_button.dart';
import '../widgets/page_header.dart';
import '../widgets/product_card.dart';

class ProductListPage extends StatefulWidget {
  final String category;
  final int count;

  const ProductListPage({super.key, required this.category, this.count = 128});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  String selectedType = 'Tous';

  @override
  Widget build(BuildContext context) {
    // « Populaires » n'est pas une catégorie : on montre tout
    final categoryProducts = widget.category == 'Populaires'
        ? allProducts
        : allProducts
              .where((product) => product.categories.contains(widget.category))
              .toList();
    final types = {for (final product in categoryProducts) product.type};
    final products = categoryProducts
        .where(
          (product) => selectedType == 'Tous' || product.type == selectedType,
        )
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const BottomNav(currentIndex: 1),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 8, bottom: 24),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: PageHeader(
                  title: widget.category,
                  subtitle: '${widget.count} produits',
                  action: HeaderIconButton(
                    icon: Icons.filter_list,
                    onTap: () {},
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 36,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    typeChip('Tous'),
                    for (final type in types) typeChip(type),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    sortRow(),
                    const SizedBox(height: 16),
                    productsGrid(products),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget typeChip(String type) {
    final isSelected = type == selectedType;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = type;
        });
      },
      child: Container(
        height: 36,
        alignment: Alignment.center,
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.green : AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppColors.green : AppColors.border,
          ),
        ),
        child: Text(
          type,
          style: TextStyle(
            color: isSelected ? AppColors.white : AppColors.darkGrey,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget sortRow() {
    return const Row(
      children: [
        Expanded(
          child: Text.rich(
            TextSpan(
              text: 'Trier par : ',
              style: TextStyle(color: AppColors.grey, fontSize: 13),
              children: [
                TextSpan(
                  text: 'Populaires',
                  style: TextStyle(
                    color: AppColors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
        Icon(Icons.local_shipping_outlined, size: 16, color: AppColors.green),
        SizedBox(width: 6),
        Text(
          'Livraison gratuite',
          style: TextStyle(
            color: AppColors.green,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget productsGrid(List<Product> products) {
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 244,
      ),
      children: [
        for (final product in products)
          ProductCard(
            product: product,
            isFavorite: product == watch || product == sneakers,
          ),
      ],
    );
  }
}
