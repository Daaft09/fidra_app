import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/models/screens/home_screen.dart';
import 'package:fidra_app/features/exercise/models/screens/quests_screen.dart';
import 'package:fidra_app/features/exercise/models/screens/create_screen.dart';
import 'package:fidra_app/widgets/custom_bottom_nav.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // On calcule la taille de l'écran pour bien placer la séparation
    final screenWidth = MediaQuery.of(context).size.width;
    final tealSidebarWidth = 100.0; // La largeur de la bande bleue à gauche
    final purpleAreaWidth = screenWidth - tealSidebarWidth;

    // Fausse base de données des joueurs AVEC images
    final List<Map<String, dynamic>> players = [
      {"name": "Chris", "xp": "447 XP", "league": "Watercolor League", "image": "assets/images/chris.jpg"},
      {"name": "Knight07", "xp": "421 XP", "league": "Watercolor League", "image": "assets/images/knight.jpg"},
      {"name": "Lara", "xp": "398 XP", "league": "Watercolor League", "image": "assets/images/lara.jpg"},
      {"name": "Slothyyy", "xp": "325 XP", "league": "Watercolor League", "image": "assets/images/sloth.jpg"},
      {"name": "Kay", "xp": "294 XP", "league": "Watercolor League", "image": "assets/images/kay.jpg"},
    ];

    return Scaffold(
      backgroundColor: AppColors.tealBlue, // Le fond global est bleu
      body: SafeArea(
        child: Column(
          children: [
            // 1. LES PETITES FIoles D'ENCRE EN HAUT (Décoration)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  5,
                  (index) => const Icon(Icons.water_drop, color: Colors.black54, size: 28),
                ),
              ),
            ),

            // 2. LA ZONE DE CLASSEMENT (Avec le Stack pour les chevauchements)
            Expanded(
              child: Stack(
                children: [
                  // A. LE FOND VIOLET (Décalé vers la droite)
                  Positioned(
                    top: 20, // Un peu d'espace en haut
                    bottom: 0,
                    right: 0,
                    width: purpleAreaWidth,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: AppColors.backgroundPurple,
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(0)),
                      ),
                    ),
                  ),

                  // B. LE BADGE ROUGE EN HAUT
                  Positioned(
                    top: 0,
                    left: tealSidebarWidth - 25, // Pile sur la bordure (50/2)
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: const Color(0xFF6B2D46), // Ton rouge/bordeaux foncé
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.water_drop, color: Colors.black54, size: 24),
                    ),
                  ),

                  // C. LA LISTE DES JOUEURS
                  Positioned(
                    top: 60, // On commence en dessous du badge rouge
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: ListView.builder(
                      itemCount: players.length,
                      itemBuilder: (context, index) {
                        final player = players[index];
                        return _buildPlayerRow(player, tealSidebarWidth);
                      },
                    ),
                  ),

                  // D. LE BADGE COURONNE EN BAS
                  Positioned(
                    bottom: 10,
                    right: purpleAreaWidth / 2 - 10, // Centré dans la zone violette
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        color: Color(0xFF6B2D46),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.workspace_premium, color: Colors.black87, size: 36),
                    ),
                  ),
                ],
              ),
            ),

            // 3. LA BARRE DE NAVIGATION (Couronne active)
           const CustomBottomNav(currentIndex: 2),
          ],
        ),
      ),
    );
  }

  // --- SOUS-COMPOSANT : LIGNE D'UN JOUEUR ---
  Widget _buildPlayerRow(Map<String, dynamic> player, double tealSidebarWidth) {
    return Container(
      height: 100,
      margin: const EdgeInsets.only(bottom: 16),
      child: Stack(
        children: [
          // 1. Les Textes (Nom, XP, Ligue)
          Positioned(
            left: tealSidebarWidth + 50, // Décale le texte après l'avatar
            right: 16,
            top: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      player["name"],
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      player["xp"],
                      style: TextStyle(
                        color: AppColors.textWhite.withOpacity(0.7),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Text(
                  player["league"],
                  style: const TextStyle(
                    color: Colors.blueAccent, // Le bleu vif de ta maquette
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          
          // 2. L'Avatar qui chevauche la bordure
          Positioned(
            left: tealSidebarWidth - 40, // Pile au milieu de la bordure
            top: 10,
            child: CircleAvatar(
              radius: 40,
              backgroundColor: AppColors.backgroundPurple, // Couleur de secours au cas où
              backgroundImage: AssetImage(player["image"]), // On charge l'image du joueur !
            ),
          ),
        ],
      ),
    );
  }
}