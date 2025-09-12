import 'package:flutter/material.dart';

class BottomNavItem {
  final IconData icon;
  final String label;

  const BottomNavItem({required this.icon, required this.label});
}

class BottomNavData {
  static const List<BottomNavItem> items = [
    BottomNavItem(icon: Icons.home, label: "Home"),
    BottomNavItem(icon: Icons.favorite_outline, label: "Favorites"),
    BottomNavItem(icon: Icons.shopping_cart, label: "My Orders"),
    BottomNavItem(icon: Icons.person_outline, label: "My Profile"),
  ];
}
