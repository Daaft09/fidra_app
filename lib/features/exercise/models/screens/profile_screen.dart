import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/widgets/custom_bottom_nav.dart'; // 👈 Import de la nouvelle barre de navigation

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            // 1. LE TITRE PRINCIPAL
            const Text(
              "My book",
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 30),

            // 2. L'AVATAR ET LE NOM
            Column(
              children: [
                // 👈 L'image de Tiana remplace l'ancien Container avec l'icône !
                const CircleAvatar(
                  radius: 40, // Plus grand que sur l'accueil (40 au lieu de 24)
                  backgroundColor: Colors.transparent,
                  backgroundImage: AssetImage('assets/images/tiana.jpg'), 
                ),
                const SizedBox(height: 12),
                const Text(
                  "Tiana",
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // 3. LA GRILLE DES STATISTIQUES (2x2)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.9,
                  children: [
                    // Carte 1 : Longest Streak (Avec la potion)
                    _buildStatCard(
                      title: "Your longest streak",
                      content: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // 👈 L'image de la potion !
                          Image.asset('assets/images/potion.png', width: 28, height: 28),
                          const SizedBox(width: 8),
                          const Text("109 days", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),

                    // Carte 2 : Current Chapter
                    _buildStatCard(
                      title: "Your current chapter",
                      content: const Center(
                        child: Text("Perspective", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      ),
                    ),

                    // Carte 3 : Current Rank (Avec la couronne/rang)
                    _buildStatCard(
                      title: "Your current rank",
                      content: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // 👈 L'image du rang/couronne !
                          Image.asset('assets/images/master.png', width: 28, height: 28),
                          const SizedBox(width: 8),
                          const Text("Master", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),

                    // Carte 4 : Current Level
                    _buildStatCard(
                      title: "Your current level",
                      content: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("89", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          // La petite barre de progression personnalisée
                          Container(
                            width: 120,
                            height: 24,
                            decoration: BoxDecoration(
                              color: Colors.black, // Fond noir de la barre
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Stack(
                              children: [
                                Container(
                                  width: 105, 
                                  decoration: BoxDecoration(
                                    color: AppColors.accentYellow,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                const Center(
                                  child: Text(
                                    "1357/1479", 
                                    style: TextStyle(color: AppColors.backgroundPurple, fontSize: 10, fontWeight: FontWeight.bold)
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 4. LA BARRE DE NAVIGATION (Aucun index actif car on n'est pas sur les onglets principaux)
            const CustomBottomNav(currentIndex: -1),
          ],
        ),
      ),
    );
  }

  // --- SOUS-COMPOSANT : CARTE DE STATISTIQUE ---
  Widget _buildStatCard({required String title, required Widget content}) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: AppColors.tealBlue,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly, 
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.backgroundPurple,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          content,
        ],
      ),
    );
  }
}