import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:project_week_one/homepage.dart';
import 'package:project_week_one/onboarding.dart';
import 'package:project_week_one/repositories/auth_repository.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startApp();
    });
  }

  Future<void> _startApp() async {
    await Future.delayed(const Duration(seconds: 3));

    final auth = AuthRepository();
    final loggedIn = await auth.isLoggedIn();

    if (!mounted) return;

    if (loggedIn) {
      final userName = await auth.getUserName();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomePage(
            name: userName ?? '',
          ),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const OnBoardingView(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 52, 21, 5),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'lib/assets/animations/cofeelogo.json',
              height: 220,
              repeat: true,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 10),

            const Text(
              'Brew & Go',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Premium Coffee Delivery',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}