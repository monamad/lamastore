import 'package:flutter/material.dart';
import 'package:lamastore/core/constants.dart';
import 'package:lamastore/features/main_layout/logic/bottom_nav_data.dart';
import 'package:lamastore/features/main_layout/logic/main_layout_controller.dart';

class MainLayoutBottomNavBar extends StatelessWidget {
  final MainLayoutController controller;

  const MainLayoutBottomNavBar({super.key, required this.controller});

  @override
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller.selectedIndex,
      builder: (context, value, child) {
        return BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: value,
          onTap: controller.onItemTapped,
          selectedItemColor: Color(Constants.mainColor),
          unselectedItemColor: Colors.grey[500],
          items: BottomNavData.items
              .map(
                (item) => BottomNavigationBarItem(
                  icon: Icon(item.icon),
                  label: item.label,
                ),
              )
              .toList(),
        );
      },
    );
  }
}
