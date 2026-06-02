import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // 👈 On importe Provider
import 'package:fidra_app/features/onboarding/screens/intro_screen.dart';
import 'package:fidra_app/features/exercise/models/screens/home_screen.dart'; // 👈 Ajoute ceci
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/providers/lesson_provider.dart';
import 'package:fidra_app/features/exercise/models/screens/exercise_screen.dart';
import 'package:fidra_app/features/auth/screens/sign_up_screen.dart';

void main() {
  runApp(
    // On initialise le provider tout en haut de l'arbre de l'application
    ChangeNotifierProvider(
      create: (context) => LessonProvider(),
      child: const FidraApp(),
    ),
  );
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
      home: const IntroScreen(),
    );
  }
}