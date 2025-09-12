import 'package:flutter/material.dart';
import 'package:lamastore/core/routing/routes.dart';

import 'package:lamastore/features/main_layout_features/favorite/view/favorite_view.dart';
import 'package:lamastore/features/main_layout_features/home/view/home_view.dart';
import 'package:lamastore/features/main_layout_features/my_orders/view/my_orders_view.dart'
    show MyOrdersView;
import 'package:lamastore/features/main_layout_features/my_profile/view/my_profile_view.dart';

class MainLayoutRouter {
  // Tab 0 HomeView
  static Route<dynamic> generateHomeRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.homeRoute:
        return MaterialPageRoute(builder: (_) => const HomeView());
      default:
        return MaterialPageRoute(builder: (_) => const HomeView());
    }
  }

  // Tab 1  FavoriteView
  static Route<dynamic> generateFavoriteRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.favoriteRoute:
        return MaterialPageRoute(builder: (_) => const FavoriteView());
      default:
        return MaterialPageRoute(builder: (_) => const FavoriteView());
    }
  }

  // Tab 2 MyOrdersView
  static Route<dynamic> generateMyOrdersRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.myOrdersRoute:
        return MaterialPageRoute(builder: (_) => const MyOrdersView());
      default:
        return MaterialPageRoute(builder: (_) => const MyOrdersView());
    }
  }

  // Tab 3 MyProfileView
  static Route<dynamic> generateMyProfileRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.myProfileRoute:
        return MaterialPageRoute(builder: (_) => const MyProfileView());
      default:
        return MaterialPageRoute(builder: (_) => const MyProfileView());
    }
  }
}
