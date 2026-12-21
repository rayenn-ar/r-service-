import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/product.dart';
import '../widgets/header_icon_button.dart';
import '../widgets/page_header.dart';
import '../widgets/primary_button.dart';
import '../widgets/summary_row.dart';
import 'delivery_page.dart';

class CartItem {
  final Product product;
  final String option;
  int quantity;

  CartItem({required this.product, required this.option, this.quantity = 1});
}

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final items = [
    CartItem(product: earbuds, option: 'Couleur : Noir'),
    CartItem(product: sneakers, option: 'Pointure : 42'),
    CartItem(product: lamp, option: 'Couleur : Sable', quantity: 2),
  ];

  @override
  Widget build(BuildContext context) {
    int count = 0;
    double subtotal = 0;
    for (final item in items) {
      count += item.quantity;
      subtotal += item.product.price * item.quantity;
    }
    // Code promo RSERVICE10 : −10 %
    final discount = subtotal * 0.10;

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
                      title: 'Mon panier',
                      subtitle: count > 1
                          ? '$count articles'
                          : '$count article',
                      action: HeaderIconButton(
                        icon: Icons.delete_outline,
                        onTap: () {
                          setState(() {
                            items.clear();
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (items.isEmpty)
                      emptyCart()
                    else ...[
                      for (final item in items) ...[
                        cartCard(item),
                        const SizedBox(height: 10),
                      ],
                      const SizedBox(height: 6),
                      promoCode(),
                      const SizedBox(height: 16),
                      summary(subtotal, discount),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: items.isEmpty
                  ? PrimaryButton(
                      text: 'Continuer mes achats',
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    )
                  : PrimaryButton(
                      text: 'Passer la commande',
                      endIcon: Icons.chevron_right,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DeliveryPage(
                              amount: subtotal - discount,
                              articleCount: items.length,
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget emptyCart() {
    return Padding(
      padding: const EdgeInsets.only(top: 120),
      child: Column(
        children: [
          Container(
            width: 92,
            height: 92,
            decoration: const BoxDecoration(
              color: AppColors.veryLightGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.shopping_cart_outlined,
              size: 40,
              color: AppColors.green,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Votre panier est vide',
            style: TextStyle(
              color: AppColors.black,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget cartCard(CartItem item) {
    final product = item.product;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: product.backgroundColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(product.icon, size: 36, color: product.iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.option,
                  style: const TextStyle(color: AppColors.grey, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        formatPrice(product.price * item.quantity),
                        style: const TextStyle(
                          color: AppColors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    quantitySelector(item),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget quantitySelector(CartItem item) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: AppColors.softGrey,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          quantityButton(Icons.remove, AppColors.white, AppColors.black, () {
            setState(() {
              // À 1, le bouton moins retire l'article
              if (item.quantity > 1) {
                item.quantity--;
              } else {
                items.remove(item);
              }
            });
          }),
          SizedBox(
            width: 28,
            child: Text(
              '${item.quantity}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.black,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          quantityButton(Icons.add, AppColors.green, AppColors.white, () {
            setState(() {
              item.quantity++;
            });
          }),
        ],
      ),
    );
  }

  Widget quantityButton(
    IconData icon,
    Color background,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 15, color: color),
      ),
    );
  }

  Widget promoCode() {
    return CustomPaint(
      foregroundPainter: DashedBorderPainter(),
      child: Container(
        height: 52,
        padding: const EdgeInsets.only(left: 14, right: 6),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            const Icon(Icons.sell_outlined, size: 18, color: AppColors.green),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'RSERVICE10',
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.veryLightGreen,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check, size: 14, color: AppColors.darkGreen),
                  SizedBox(width: 4),
                  Text(
                    'Appliqué',
                    style: TextStyle(
                      color: AppColors.darkGreen,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget summary(double subtotal, double discount) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          SummaryRow(label: 'Sous-total', value: formatPrice(subtotal)),
          const SizedBox(height: 10),
          SummaryRow(
            label: 'Livraison',
            value: formatPrice(standardDeliveryPrice),
          ),
          const SizedBox(height: 10),
          SummaryRow(
            label: 'Réduction (−10 %)',
            value: '−${formatPrice(discount)}',
            valueColor: AppColors.green,
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, color: AppColors.divider),
          const SizedBox(height: 10),
          SummaryRow(
            label: 'Total',
            value: formatPrice(subtotal - discount + standardDeliveryPrice),
            isTotal: true,
          ),
        ],
      ),
    );
  }
}

// Dessine le contour en pointillés du code promo
class DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.mediumGreen
      ..style = PaintingStyle.stroke;
    final border = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(0.5),
          const Radius.circular(14),
        ),
      );

    for (final metric in border.computeMetrics()) {
      for (double start = 0; start < metric.length; start += 7) {
        canvas.drawPath(metric.extractPath(start, start + 4), paint);
      }
    }
  }

  @override
  bool shouldRepaint(DashedBorderPainter oldDelegate) => false;
}
