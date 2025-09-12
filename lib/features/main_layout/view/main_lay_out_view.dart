import 'package:flutter/material.dart';
import 'package:lamastore/features/main_layout/logic/main_layout_controller.dart';
import 'package:lamastore/features/main_layout/view/widgets/bottom_nav_tab_view.dart';
import 'package:lamastore/features/main_layout/view/widgets/main_layout_bottom_nav_bar.dart';

class MainLayOutView extends StatelessWidget {
  final MainLayoutController controller;

  const MainLayOutView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BottomNavTabView(controller: controller, tabIndex: 0), // Home
          BottomNavTabView(controller: controller, tabIndex: 1), // Favorites
          BottomNavTabView(controller: controller, tabIndex: 2), // My Orders
          BottomNavTabView(controller: controller, tabIndex: 3), // My Profile
        ],
      ),
      bottomNavigationBar: MainLayoutBottomNavBar(controller: controller),
    );
  }
}
