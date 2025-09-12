import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lamastore/core/routing/main_layout_router.dart';
import 'package:lamastore/core/routing/routes.dart';

class MainLayoutController {
  final ValueNotifier<int> _selectedIndex = ValueNotifier(0);

  // Navigator keys for each tab
  final List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  // Getters
  ValueListenable<int> get selectedIndex => _selectedIndex;
  List<GlobalKey<NavigatorState>> get navigatorKeys => _navigatorKeys;

  // Handle tab selection
  void onItemTapped(int index) {
    _switchToTab(index);
  }

  // Internal method to switch tabs
  void _switchToTab(int index) {
    _selectedIndex.value = index;
  }

  // Generate route for each tab
  Route<dynamic>? generateRoute(RouteSettings routeSettings, int tabIndex) {
    switch (tabIndex) {
      case 0:
        return MainLayoutRouter.generateHomeRoute(routeSettings);
      case 1:
        return MainLayoutRouter.generateMyOrdersRoute(routeSettings);
      case 2:
        return MainLayoutRouter.generateFavoriteRoute(routeSettings);

      case 3:
        return MainLayoutRouter.generateMyProfileRoute(routeSettings);
      default:
        return MainLayoutRouter.generateHomeRoute(routeSettings);
    }
  }

  // Get initial route for each tab
  String getInitialRoute(int index) {
    switch (index) {
      case 0:
        return Routes.favoriteRoute;
      case 1:
        return Routes.homeRoute;

      case 2:
        return Routes.myOrdersRoute;
      case 3:
        return Routes.myProfileRoute;
      default:
        return Routes.homeRoute;
    }
  }
}
