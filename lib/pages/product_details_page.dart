import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/product.dart';
import '../widgets/bottom_panel.dart';
import '../widgets/header_icon_button.dart';
import '../widgets/primary_button.dart';
import '../widgets/round_back_button.dart';
import 'cart_page.dart';

class ProductDetailsPage extends StatefulWidget {
  final Product product;
  final bool isFavorite;

  const ProductDetailsPage({
    super.key,
    required this.product,
    this.isFavorite = false,
  });

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  late bool isFavorite = widget.isFavorite;
  String selectedColor = 'Noir';
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: BottomPanel(
        child: Row(
          children: [
            quantitySelector(),
            const SizedBox(width: 10),
            Expanded(
              child: PrimaryButton(
                text: 'Ajouter · ${formatPrice(product.price * quantity)}',
                icon: Icons.shopping_cart_outlined,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartPage()),
                  );
                },
              ),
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
              header(),
              const SizedBox(height: 16),
              productImage(product),
              const SizedBox(height: 16),
              titleSection(product),
              const SizedBox(height: 16),
              priceRow(product),
              if (product.hasColors) ...[
                const SizedBox(height: 16),
                colorsSection(),
              ],
              const SizedBox(height: 16),
              Text(
                product.description,
                style: const TextStyle(
                  color: AppColors.grey,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              deliveryInfo(),
            ],
          ),
        ),
      ),
    );
  }

  Widget header() {
    return Row(
      children: [
        const RoundBackButton(),
        const Spacer(),
        HeaderIconButton(icon: Icons.share_outlined, onTap: () {}),
        const SizedBox(width: 10),
        HeaderIconButton(
          icon: isFavorite ? Icons.favorite : Icons.favorite_border,
          color: AppColors.red,
          backgroundColor: AppColors.veryLightRed,
          borderColor: AppColors.redBorder,
          onTap: () {
            setState(() {
              isFavorite = !isFavorite;
            });
          },
        ),
      ],
    );
  }

  Widget productImage(Product product) {
    return Container(
      width: double.infinity,
      height: 250,
      decoration: BoxDecoration(
        color: product.backgroundColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(product.icon, size: 120, color: product.iconColor),
          if (product.isPromo)
            Positioned(
              top: 14,
              left: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '−${product.discount} %',
                  style: const TextStyle(
                    color: AppColors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          Positioned(
            bottom: 14,
            child: Row(
              children: [
                imageDot(22, AppColors.green),
                const SizedBox(width: 6),
                imageDot(6, AppColors.mediumGreen),
                const SizedBox(width: 6),
                imageDot(6, AppColors.mediumGreen),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget imageDot(double width, Color color) {
    return Container(
      width: width,
      height: 6,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }

  Widget titleSection(Product product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${product.type} · ${product.brand}',
          style: const TextStyle(
            color: AppColors.green,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          product.name,
          style: const TextStyle(
            color: AppColors.black,
            fontSize: 23,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(Icons.star, size: 15, color: AppColors.orange),
            const SizedBox(width: 6),
            Text.rich(
              TextSpan(
                style: const TextStyle(color: AppColors.grey, fontSize: 13),
                children: [
                  TextSpan(
                    text: product.rating,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(text: ' · ${product.reviews} avis · '),
                  const TextSpan(
                    text: 'En stock',
                    style: TextStyle(
                      color: AppColors.green,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget priceRow(Product product) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          formatPrice(product.price),
          style: const TextStyle(
            color: AppColors.black,
            fontSize: 26,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (product.isPromo) ...[
          const SizedBox(width: 10),
          Text(
            formatPrice(product.oldPrice!),
            style: const TextStyle(
              color: AppColors.mediumGrey,
              fontSize: 15,
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ],
      ],
    );
  }

  Widget colorsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: 'Couleur : ',
            style: const TextStyle(
              color: AppColors.black,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
            children: [
              TextSpan(
                text: selectedColor,
                style: const TextStyle(
                  color: AppColors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            colorCircle('Noir', AppColors.black),
            const SizedBox(width: 10),
            colorCircle('Blanc', const Color(0xFFF3F4F0)),
            const SizedBox(width: 10),
            colorCircle('Vert sauge', const Color(0xFF7FA79A)),
          ],
        ),
      ],
    );
  }

  Widget colorCircle(String name, Color color) {
    final isSelected = name == selectedColor;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = name;
        });
      },
      child: Container(
        width: 40,
        height: 40,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? AppColors.green : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      ),
    );
  }

  Widget deliveryInfo() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.local_shipping_outlined,
                size: 18,
                color: AppColors.green,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    text: 'Livraison gratuite',
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                    children: [
                      TextSpan(
                        text: ' · reçue sous 24–48 h',
                        style: TextStyle(fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.undo, size: 18, color: AppColors.green),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Retour gratuit sous 14 jours',
                  style: TextStyle(color: AppColors.black, fontSize: 13),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget quantitySelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.softGrey,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          quantityButton(Icons.remove, () {
            if (quantity > 1) {
              setState(() {
                quantity--;
              });
            }
          }),
          SizedBox(
            width: 32,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.black,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          quantityButton(Icons.add, () {
            setState(() {
              quantity++;
            });
          }),
        ],
      ),
    );
  }

  Widget quantityButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 18, color: AppColors.black),
      ),
    );
  }
}
