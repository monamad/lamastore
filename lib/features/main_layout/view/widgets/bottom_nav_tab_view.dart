import 'package:flutter/material.dart';
import 'package:lamastore/features/main_layout/logic/main_layout_controller.dart';

class BottomNavTabView extends StatelessWidget {
  final MainLayoutController controller;
  final int tabIndex;

  const BottomNavTabView({
    super.key,
    required this.controller,
    required this.tabIndex,
  });

  @override
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller.selectedIndex,
      builder: (context, value, child) {
        return Offstage(
          offstage: value != tabIndex,
          child: Navigator(
            key: controller.navigatorKeys[tabIndex],
            initialRoute: controller.getInitialRoute(tabIndex),
            onGenerateRoute: (routeSettings) =>
                controller.generateRoute(routeSettings, tabIndex),
          ),
        );
      },
    );
  }
}
