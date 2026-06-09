import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/models/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  // Cette fonction attend 2.5 secondes puis ouvre l'écran d'accueil
  _navigateToHome() async {
    await Future.delayed(const Duration(milliseconds: 2500));
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🌟 Remplace 'potion.png' par le chemin exact de ton image de mascotte !
            Image.asset('assets/images/mascotte_idle.webp', width: 150), 
            const SizedBox(height: 24),
            const Text(
              "FIDRA",
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 48,
                fontWeight: FontWeight.w900,
                letterSpacing: 2.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}