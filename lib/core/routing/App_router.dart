import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:lamastore/core/routing/routes.dart';
import 'package:lamastore/features/Auth/domain/repositories/auth_repository.dart';
import 'package:lamastore/features/Auth/logic/cubit/auth_cubit.dart';
import 'package:lamastore/features/Auth/view/login_view.dart';
import 'package:lamastore/features/Auth/view/register_view.dart';
import 'package:lamastore/features/Auth/view/verification_view.dart';
import 'package:lamastore/features/main_layout/logic/main_layout_controller.dart';
import 'package:lamastore/features/main_layout/view/main_lay_out_view.dart';
import 'package:lamastore/features/welcome_page/logic/image_index_provider.dart';
import 'package:lamastore/features/welcome_page/view/welcome_page_view.dart';
import 'package:provider/provider.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.initialRoute:
        {
          final user = FirebaseAuth.instance.currentUser;
          if (user == null) {
            return MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider(
                create: (context) => SliderIndexProvider(),
                child: const WelcomePageView(),
              ),
              settings: const RouteSettings(name: Routes.welcomePageRoute),
            );
          } else if (user.emailVerified) {
            return MaterialPageRoute(
              builder: (_) =>
                  MainLayOutView(controller: MainLayoutController()),
              settings: const RouteSettings(name: Routes.mainLayoutRoute),
            );
          } else {
            return MaterialPageRoute(
              builder: (_) => const VerificationView(),
              settings: const RouteSettings(name: Routes.verificationRoute),
            );
          }
        }
      case Routes.welcomePageRoute:
        return MaterialPageRoute(
          builder: (_) => ChangeNotifierProvider(
            create: (context) => SliderIndexProvider(),
            child: const WelcomePageView(),
          ),
        );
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
      case Routes.mainLayoutRoute:
        return MaterialPageRoute(
          builder: (_) => MainLayOutView(controller: MainLayoutController()),
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('No route defined}'))),
        );
    }
  }
}
