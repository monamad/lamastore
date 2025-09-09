import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:lamastore/core/networking/services/user_auth_service.dart';
import 'package:lamastore/core/routing/routes.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home View')),
      body: Center(
        child: TextButton(
          onPressed: () {
            GetIt.instance<UserAuthService>().signOut();
            Navigator.pushReplacementNamed(context, Routes.welcomePageroute);
          },
          child: Text('Home View'),
        ),
      ),
    );
  }
}
