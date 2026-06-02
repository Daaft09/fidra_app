import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/models/screens/home_screen.dart';
import 'package:fidra_app/features/exercise/models/screens/quests_screen.dart';
import 'package:fidra_app/widgets/custom_bottom_nav.dart';

class CreateScreen extends StatelessWidget {
  const CreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),
            
            // 1. LE TITRE PRINCIPAL
            const Text(
              "Create",
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 40),

            // 2. LA GRILLE DE CATÉGORIES (2 colonnes)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.9, // Rend les boutons un peu plus hauts que larges
                  children: [
                    _buildCategoryCard(title: "Body", icon: Icons.face),
                    _buildCategoryCard(title: "Fruits", icon: Icons.apple),
                    _buildCategoryCard(title: "Animals", icon: Icons.pets),
                    _buildCategoryCard(title: "Clothes", icon: Icons.checkroom),
                    _buildCategoryCard(title: "Objects", icon: Icons.cases_outlined),
                    _buildCategoryCard(title: "Landscapes", icon: Icons.landscape),
                  ],
                ),
              ),
            ),

            // 3. LA BARRE DE NAVIGATION (Palette active)
           const CustomBottomNav(currentIndex: 3),
          ],
        ),
      ),
    );
  }

  // --- SOUS-COMPOSANT : CARTE DE CATÉGORIE ---
  Widget _buildCategoryCard({required String title, required IconData icon}) {
    return GestureDetector(
      onTap: () {
        // Pour plus tard : ce qui se passe quand on clique sur une catégorie
        print("🚀 Catégorie $title sélectionnée !");
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.tealBlue,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // L'icône noire (comme sur ton wireframe)
            Icon(icon, color: Colors.black87, size: 60), 
            const SizedBox(height: 16),
            // Le texte blanc
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}