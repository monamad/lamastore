import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:lamastore/core/routing/routes.dart';
import 'package:lamastore/features/Auth/domain/repositories/auth_repository.dart';
import 'package:lamastore/features/Auth/logic/cubit/auth_cubit.dart';
import 'package:lamastore/features/Auth/view/login_view.dart';
import 'package:lamastore/features/Auth/view/register_view.dart';
import 'package:lamastore/features/Auth/view/verification_view.dart';
import 'package:lamastore/features/main_layout/view/home_view.dart';
import 'package:lamastore/features/welcome_page/view/welcome_page_view.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.welcomePageroute:
        return MaterialPageRoute(builder: (_) => const WelcomePageView());
      case Routes.registerRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) =>
                AuthCubit(GetIt.instance.get<AuthRepository>()),
            child: const RegisterView(),
          ),
        );
      case Routes.loginRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) =>
                AuthCubit(GetIt.instance.get<AuthRepository>()),
            child: const LoginView(),
          ),
        );
      case Routes.verificationRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) =>
                AuthCubit(GetIt.instance.get<AuthRepository>()),
            child: const VerificationView(),
          ),
        );
      case Routes.homeroute:
        return MaterialPageRoute(builder: (_) => const HomeView());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('No route defined}'))),
        );
    }
  }
}
