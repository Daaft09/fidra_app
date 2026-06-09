import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';
// 🌟 NOUVEAU : Importe le Splash Screen au lieu du HomeScreen
import 'package:fidra_app/features/onboarding/screens/splash_screen.dart'; 

void main() {
  runApp(const FidraApp());
}

class FidraApp extends StatelessWidget {
  const FidraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fidra - Learn Drawing',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.backgroundPurple,
        primaryColor: AppColors.tealBlue,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: AppColors.textWhite),
          bodyMedium: TextStyle(color: AppColors.textWhite),
        ),
      ),
      // 🌟 NOUVEAU : L'application démarre maintenant ici !
      home: const SplashScreen(), 
    );
  }
}