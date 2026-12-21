import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class Product {
  final String name;
  final String brand;
  final String type;
  final List<String> categories;
  final String rating;
  final String reviews;
  final double price;
  final double? oldPrice;
  final String description;
  final bool hasColors;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;

  const Product({
    required this.name,
    required this.brand,
    required this.type,
    required this.categories,
    required this.rating,
    required this.reviews,
    required this.price,
    this.oldPrice,
    required this.description,
    this.hasColors = false,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
  });

  bool get isPromo => oldPrice != null;

  // Réduction en %, par exemple 31
  int get discount {
    if (oldPrice == null) return 0;
    return ((1 - price / oldPrice!) * 100).round();
  }
}

// 89 devient « 89,000 DT »
String formatPrice(double price) {
  return '${price.toStringAsFixed(3).replaceAll('.', ',')} DT';
}

// Produits fictifs de la maquette
const earbuds = Product(
  name: 'Écouteurs sans fil Pro',
  brand: 'SoundMax',
  type: 'Audio',
  categories: ['Électronique'],
  rating: '4,8',
  reviews: '326',
  price: 89,
  oldPrice: 129,
  description: 'Réduction de bruit active, 30 h d’autonomie avec le boîtier et charge rapide USB-C. Résistants à l’eau et à la transpiration.',
  hasColors: true,
  icon: Icons.headphones_outlined,
  iconColor: AppColors.green,
  backgroundColor: AppColors.veryLightGreen,
);

const smartphone = Product(
  name: 'Smartphone A15 128 Go',
  brand: 'Nova',
  type: 'Téléphones',
  categories: ['Électronique'],
  rating: '4,7',
  reviews: '530',
  price: 749,
  oldPrice: 799,
  description: 'Grand écran lumineux, 128 Go de stockage et une batterie qui tient toute la journée.',
  hasColors: true,
  icon: Icons.smartphone,
  iconColor: AppColors.blue,
  backgroundColor: AppColors.veryLightBlue,
);

const watch = Product(
  name: 'Montre connectée S3',
  brand: 'Nova',
  type: 'Montres',
  categories: ['Électronique'],
  rating: '4,6',
  reviews: '184',
  price: 159,
  description: 'Suivi du sport, du sommeil et du rythme cardiaque, avec les notifications de votre téléphone au poignet.',
  hasColors: true,
  icon: Icons.watch_outlined,
  iconColor: AppColors.blue,
  backgroundColor: AppColors.veryLightBlue,
);

const lamp = Product(
  name: 'Lampe de bureau LED',
  brand: 'Lumo',
  type: 'Accessoires',
  categories: ['Électronique', 'Maison', 'Maison & déco'],
  rating: '4,4',
  reviews: '76',
  price: 45.5,
  description: 'Lumière douce et réglable, idéale pour travailler ou lire le soir. Faible consommation.',
  icon: Icons.light_outlined,
  iconColor: AppColors.brown,
  backgroundColor: AppColors.veryLightOrange,
);

const sneakers = Product(
  name: 'Sneakers Urban blanches',
  brand: 'Urban',
  type: 'Chaussures',
  categories: ['Mode', 'Mode femme', 'Mode homme', 'Sport'],
  rating: '4,7',
  reviews: '412',
  price: 120,
  oldPrice: 150,
  description: 'Des sneakers blanches légères et confortables, faciles à porter tous les jours.',
  icon: Icons.directions_run,
  iconColor: AppColors.darkGrey,
  backgroundColor: AppColors.veryLightGrey,
);

const perfume = Product(
  name: 'Parfum Ambre 100 ml',
  brand: 'Ambre',
  type: 'Parfums',
  categories: ['Beauté'],
  rating: '4,9',
  reviews: '251',
  price: 98,
  oldPrice: 115,
  description: 'Un parfum chaud et élégant aux notes d’ambre, pour la journée comme pour le soir.',
  icon: Icons.sanitizer_outlined,
  iconColor: AppColors.pink,
  backgroundColor: AppColors.veryLightPink,
);

const backpack = Product(
  name: 'Sac à dos City 20L',
  brand: 'City',
  type: 'Sacs',
  categories: ['Mode', 'Mode femme', 'Mode homme', 'Enfants & jouets'],
  rating: '4,5',
  reviews: '98',
  price: 65,
  description: 'Un sac de 20 litres avec une poche pour ordinateur, pratique en ville comme en week-end.',
  icon: Icons.backpack_outlined,
  iconColor: AppColors.brown,
  backgroundColor: AppColors.veryLightOrange,
);

const coffeeMachine = Product(
  name: 'Cafetière expresso',
  brand: 'Barista',
  type: 'Cuisine',
  categories: ['Maison', 'Maison & déco', 'Épicerie fine'],
  rating: '4,6',
  reviews: '140',
  price: 239,
  description: 'Un vrai expresso à la maison en quelques secondes, avec un réservoir facile à remplir.',
  icon: Icons.coffee_outlined,
  iconColor: AppColors.darkGrey,
  backgroundColor: AppColors.veryLightGrey,
);

const allProducts = [
  earbuds,
  smartphone,
  watch,
  lamp,
  sneakers,
  perfume,
  backpack,
  coffeeMachine,
];
