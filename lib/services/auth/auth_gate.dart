import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery_app/pages/home_page.dart';
import 'package:food_delivery_app/services/auth/login_or_register.dart';

// AuthGate widget determines which screen to show based on authentication state
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Listen to authentication state changes
      body: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // If the user is logged in, show the HomePage
          if (snapshot.hasData) {
            return const HomePage();
          }
          // If the user is not logged in, show the LoginOrRegister screen
          else {
            return const LoginOrRegister();
          }
        },
      ),
    );
  }
}
