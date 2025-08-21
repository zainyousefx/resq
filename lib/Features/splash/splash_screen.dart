import 'package:flutter/material.dart';
import '../../../data/services/auth_service.dart';
import '../../navigation_menu.dart';
import '../auth/screens/onboarding/onboarding.dart';

class DeciderScreen extends StatelessWidget {
  const DeciderScreen({super.key});

  Future<bool> _isLoggedIn() async {
    final token = await AuthService.getAccessToken();
    await Future.delayed(const Duration(milliseconds: 500));
    return token != null && token.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _isLoggedIn(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Show splash/loading while checking
          return  Scaffold(
            body: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/logos/splash-logo-white.png'),
                  fit: BoxFit.cover, // makes the image fill the screen
                ),
              ),)
          );
        }

        if (snapshot.data == true) {
          return const NavigationMenu(); // If logged in
        } else {
          return const OnBoardingScreen(); // If not logged in
        }
      },
    );
  }
}
