import 'product.dart';

class Order {
  final String number;
  final String status;
  final String articles;
  final String dates;
  final String deliveryDay;
  final double total;
  final List<Product> products;

  // Étape en cours : 0 confirmée, 1 préparation, 2 expédiée,
  // 3 en livraison, 4 livrée
  final int currentStep;
  final List<String> stepDates;

  const Order({
    required this.number,
    required this.status,
    required this.articles,
    required this.dates,
    required this.deliveryDay,
    required this.total,
    required this.products,
    required this.currentStep,
    required this.stepDates,
  });

  bool get isDelivered => currentStep == 4;
}

// Commandes fictives de la maquette
const shippedOrder = Order(
  number: '#RS-1042',
  status: 'Expédiée',
  articles: '3 articles',
  dates: 'Passée le 17 oct. · Livraison lun. 20 oct.',
  deliveryDay: 'Lundi 20 octobre',
  total: 277,
  products: [earbuds, sneakers, lamp],
  currentStep: 2,
  stepDates: [
    '17 oct. · 10:42',
    '17 oct. · 14:05',
    '18 oct. · 09:30 — colis remis au transporteur',
    'Prévu le 20 oct.',
    '—',
  ],
);

const preparingOrder = Order(
  number: '#RS-1040',
  status: 'En préparation',
  articles: '1 article',
  dates: 'Passée le 15 oct. · Livraison mar. 21 oct.',
  deliveryDay: 'Mardi 21 octobre',
  total: 65,
  products: [backpack],
  currentStep: 1,
  stepDates: [
    '15 oct. · 18:20',
    '16 oct. · 09:10',
    '—',
    'Prévu le 21 oct.',
    '—',
  ],
);

const deliveredOrder = Order(
  number: '#RS-1038',
  status: 'Livrée',
  articles: '1 article',
  dates: 'Passée le 11 oct. · Livrée le 15 oct.',
  deliveryDay: 'Mercredi 15 octobre',
  total: 45.5,
  products: [lamp],
  currentStep: 4,
  stepDates: [
    '11 oct. · 16:30',
    '12 oct. · 10:15',
    '13 oct. · 09:00',
    '15 oct. · 08:40',
    '15 oct. · 11:25',
  ],
);
