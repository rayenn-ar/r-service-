import 'package:flutter/material.dart';

class Address {
  final String name;
  final String contact;
  final String street;
  final String city;
  final IconData icon;
  final bool isDefault;

  const Address({
    required this.name,
    required this.contact,
    required this.street,
    required this.city,
    required this.icon,
    this.isDefault = false,
  });
}

// Adresses fictives de la maquette
const homeAddress = Address(
  name: 'Maison',
  contact: 'Rayen Ayari · 22 345 678',
  street: '12 rue du Lac Biwa, Les Berges du Lac',
  city: '1053 Tunis',
  icon: Icons.home_outlined,
  isDefault: true,
);

const workAddress = Address(
  name: 'Travail',
  contact: 'Rayen Ayari · 22 345 678',
  street: 'Immeuble Horizon, Av. Habib Bourguiba',
  city: '1001 Tunis',
  icon: Icons.inventory_2_outlined,
);

const familyAddress = Address(
  name: 'Famille',
  contact: 'Mohamed Ayari · 98 765 432',
  street: '5 rue Ibn Khaldoun',
  city: '4000 Sousse',
  icon: Icons.favorite_border,
);
