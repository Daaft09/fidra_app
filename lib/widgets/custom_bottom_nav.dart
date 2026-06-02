import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/models/screens/home_screen.dart';
import 'package:fidra_app/features/exercise/models/screens/quests_screen.dart';
import 'package:fidra_app/features/exercise/models/screens/leaderboard_screen.dart';
import 'package:fidra_app/features/exercise/models/screens/create_screen.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex; 
  
  const CustomBottomNav({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: const BoxDecoration(
        color: AppColors.tealBlue,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(context, iconPath: 'assets/images/home_icon.png', index: 0, targetPage: const HomeScreen()),
          _buildNavItem(context, iconPath: 'assets/images/wand_icon.png', index: 1, targetPage: const QuestsScreen()),
          _buildNavItem(context, iconPath: 'assets/images/crown_icon.png', index: 2, targetPage: const LeaderboardScreen()),
          _buildNavItem(context, iconPath: 'assets/images/palette_icon.png', index: 3, targetPage: const CreateScreen()),
        ],
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, {required String iconPath, required int index, required Widget targetPage}) {
    bool isActive = currentIndex == index;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (!isActive) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => targetPage),
          );
        }
      },
      child: isActive
          ? Transform.translate(
              offset: const Offset(0, -15),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.backgroundPurple,
                  shape: BoxShape.circle,
                ),
                // Si tu n'as pas encore tes images, remplace Image.asset par Icon pour l'instant !
                // Mais avec ce code, si tes images sont bien nommées, ça marchera.
                child: Image.asset(iconPath, width: 32, height: 32),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(iconPath, width: 36, height: 36),
            ),
    );
  }
}