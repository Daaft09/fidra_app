import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/models/screens/home_screen.dart';
import 'package:fidra_app/widgets/custom_bottom_nav.dart';

class QuestsScreen extends StatelessWidget {
  const QuestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Column(
          children: [
            // 1. L'EN-TÊTE (Profil)
            _buildTopBar(),

            // 2. LA LISTE DES QUÊTES DÉFILANTE
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(top: 20, bottom: 40),
                children: [
                  // --- SECTION 1 : SEMAINE ---
                  const Center(
                    child: Text(
                      "Quests of the Week",
                      style: TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  _buildQuestItem(
                    title: "Learns for 20 minutes",
                    current: 19,
                    target: 20,
                    isLeftAligned: true,
                    fillColor: AppColors.accentYellow,
                    bgColor: Colors.white,
                  ),
                  _buildQuestItem(
                    title: "Ends one section",
                    current: 0,
                    target: 1,
                    isLeftAligned: false,
                    fillColor: Colors.transparent, // Vide car 0
                    bgColor: const Color(0xFF9E2A2B), // Rouge foncé
                  ),
                  _buildQuestItem(
                    title: "Earns 70 XP",
                    current: 50,
                    target: 70,
                    isLeftAligned: true,
                    fillColor: AppColors.accentYellow,
                    bgColor: Colors.white,
                  ),

                  const SizedBox(height: 40),

                  // --- SECTION 2 : QUOTIDIEN ---
                  const Center(
                    child: Text(
                      "Daily Quests",
                      style: TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  _buildQuestItem(
                    title: "Complete one perfect lesson",
                    current: 0,
                    target: 1,
                    isLeftAligned: true,
                    fillColor: Colors.transparent,
                    bgColor: const Color(0xFF9E2A2B),
                  ),
                  _buildQuestItem(
                    title: "Draws three perfect lines",
                    current: 3,
                    target: 3,
                    isLeftAligned: false,
                    fillColor: AppColors.accentYellow,
                    bgColor: Colors.white,
                  ),
                  _buildQuestItem(
                    title: "Learns for 5 minutes",
                    current: 3,
                    target: 5,
                    isLeftAligned: true,
                    fillColor: AppColors.accentYellow,
                    bgColor: Colors.white,
                  ),
                ],
              ),
            ),

            // 3. LA BARRE DE NAVIGATION (Magie active)
            const CustomBottomNav(currentIndex: 1),
          ],
        ),
      ),
    );
  }

  // --- COMPOSANT : EN-TÊTE ---
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.accentYellow,
            child: Icon(Icons.face, color: AppColors.backgroundPurple, size: 30),
          ),
          const SizedBox(width: 12),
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
    );
  }

  // --- COMPOSANT : LA BARRE DE PROGRESSION CUSTOMISÉE ---
  Widget _buildQuestItem({
    required String title,
    required int current,
    required int target,
    required bool isLeftAligned,
    required Color fillColor,
    required Color bgColor,
  }) {
    // Calcul mathématique de la progression (entre 0.0 et 1.0)
    double progress = current / target;
    double barWidth = 220.0;
    double barHeight = 36.0;

    // Calcul de la position de la pastille violette (le "knob")
    double knobSize = barHeight - 8;
    double maxLeft = barWidth - barHeight; 
    double leftOffset = maxLeft * progress; 

    return Align(
      alignment: isLeftAligned ? Alignment.centerLeft : Alignment.centerRight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: isLeftAligned ? CrossAxisAlignment.start : CrossAxisAlignment.end,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            // On utilise un Stack pour superposer le fond, le remplissage, et la pastille
            SizedBox(
              width: barWidth,
              height: barHeight,
              child: Stack(
                children: [
                  // 1. Le fond de la barre (Blanc ou Rouge)
                  Container(
                    width: barWidth,
                    height: barHeight,
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(barHeight / 2),
                    ),
                  ),
                  // 2. Le remplissage (Jaune)
                  Container(
                    width: leftOffset + barHeight, 
                    height: barHeight,
                    decoration: BoxDecoration(
                      color: fillColor,
                      borderRadius: BorderRadius.circular(barHeight / 2),
                    ),
                  ),
                  // 3. Le texte (ex: 19/20) au milieu
                  Center(
                    child: Text(
                      "$current/$target",
                      style: TextStyle(
                        color: progress == 0 ? AppColors.textWhite.withOpacity(0.6) : AppColors.backgroundPurple,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  // 4. La pastille violette animée !
                  Positioned(
                    left: leftOffset + 4, // +4 pour le padding interne
                    top: 4,
                    child: Container(
                      width: knobSize,
                      height: knobSize,
                      decoration: const BoxDecoration(
                        color: AppColors.backgroundPurple,
                        shape: BoxShape.circle,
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