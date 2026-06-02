import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/models/screens/home_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // Petite fonction pour naviguer vers l'accueil quand on clique sur un bouton
  void _goToHome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 2),

            // 1. LA CARTE DE NOTIFICATION (Au centre)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: AppColors.tealBlue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Show notifications",
                      style: TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Les deux boutons côte à côte
                    Row(
                      children: [
                        // BOUTON : Refuse
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.backgroundPurple,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: () => _goToHome(context), // Passe à l'accueil
                            child: const Text(
                              "Refuse",
                              style: TextStyle(
                                // On utilise ton rouge d'erreur (ou Colors.redAccent par défaut)
                                color: Colors.redAccent, 
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(width: 16),
                        
                        // BOUTON : Authorize
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.backgroundPurple,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: () {
                              // Plus tard on ajoutera le code pour vraiment activer les notifs du téléphone ici
                              _goToHome(context); 
                            },
                            child: const Text(
                              "Authorize",
                              style: TextStyle(
                                color: AppColors.accentYellow,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),

            const Spacer(flex: 3),

            // 2. LA MASCOTTE ET SA BULLE (En bas)
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 24.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Image.asset(
                    'assets/images/fidra.png',
                    width: 100,
                    height: 120,
                    fit: BoxFit.contain,
                    errorBuilder: (c, e, s) => const Icon(Icons.emoji_emotions, color: Colors.white, size: 80),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(color: AppColors.textWhite, width: 1.0),
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(16),
                          bottomRight: Radius.circular(16),
                          bottomLeft: Radius.circular(16),
                          topLeft: Radius.circular(4),
                        ),
                      ),
                      child: const Text(
                        "How do you expect me to be by your side to teach you if you won't let me?",
                        style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}