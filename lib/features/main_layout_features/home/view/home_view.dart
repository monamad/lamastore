import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lamastore/core/routing/routes.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: TextButton(
          child: Text('Home View'),
          onPressed: () async {
            await FirebaseAuth.instance.signOut();
            Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil(
              Routes.welcomePageRoute,
              (route) => false,
            );
          },
        ),
      ),
    );
  }
}
