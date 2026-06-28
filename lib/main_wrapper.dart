import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'screens/household/household_home.dart';
import 'screens/recycler/recycler_home.dart';
import 'auth/login_screen.dart';
import 'services/auth_service.dart';

class MainWrapper extends StatelessWidget {
  const MainWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator(color: Color(0xFF1B5E20))));
        }

        if (snapshot.hasData) {
          return FutureBuilder<String?>(
            future: AuthService().getUserRole(snapshot.data!.uid),
            builder: (context, roleSnapshot) {
              if (roleSnapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(body: Center(child: CircularProgressIndicator(color: Color(0xFF1B5E20))));
              }

              String role = (roleSnapshot.data ?? 'household').toLowerCase().trim();

              if (role == 'recycler') {
                return const RecyclerHomeScreen();
              } else {
                return const HouseholdHomeScreen();
              }
            },
          );
        }
        return const LoginScreen();
      },
    );
  }
}