import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/models/screens/create_screen.dart';
import 'package:fidra_app/features/exercise/models/screens/leaderboard_screen.dart';
import 'package:fidra_app/features/exercise/models/exercise_model.dart';
import 'package:fidra_app/features/exercise/models/screens/exercise_screen.dart';
import 'package:fidra_app/widgets/custom_bottom_nav.dart';
import 'package:fidra_app/features/exercise/models/screens/quests_screen.dart'; 
import 'package:fidra_app/features/exercise/models/screens/profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context), 
            _buildDailyGoal(),
            Expanded(
              child: _buildRoadmap(context), 
            ),
            const CustomBottomNav(currentIndex: 0), 
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) { 
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0, top: 8.0, bottom: 8.0),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.transparent, 
                    backgroundImage: AssetImage('assets/images/tiana.jpg'), 
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    "Tiana",
                    style: TextStyle(color: AppColors.textWhite, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          
          Row(
            children: [
              Image.asset('assets/images/potion.png', width: 28, height: 28),
              const SizedBox(width: 8),
              const Text(
                "77",
                style: TextStyle(color: AppColors.textWhite, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildDailyGoal() {
    final days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    final statuses = [false, true, true, true, false, false, true];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.tealBlue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Daily Goal", style: TextStyle(color: AppColors.backgroundPurple, fontSize: 18, fontWeight: FontWeight.w900)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) {
              return Column(
                children: [
                  Text(days[index], style: const TextStyle(color: AppColors.backgroundPurple, fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Container(
                    width: 30, height: 45,
                    decoration: BoxDecoration(
                      color: statuses[index] ? AppColors.accentYellow : Colors.red.shade800,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Align(
                      alignment: statuses[index] ? Alignment.bottomCenter : Alignment.topCenter,
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        width: 22, height: 22,
                        decoration: BoxDecoration(color: AppColors.backgroundPurple.withOpacity(0.5), shape: BoxShape.circle),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildRoadmap(BuildContext context) { 
    final List<List<int>> fidraMatrix = [
      // --- Lettre F ---
      [1, 1, 1, 101], // 👈 Leçon 1 (Ton cercle rouge Haut-Droite)
      [1, 0, 0, 0],
      [1, 102, 104, 0], // 👈 Leçon 2 (Ton cercle rouge Milieu) + Leçon 4 (Cadenas)
      [1, 0, 0, 0],
      [103, 0, 0, 0], // 👈 Leçon 3 (Ton cercle rouge Bas)
      [0, 0, 0, 0],
      // --- Lettre I ---
      [0, 105, 1, 0], // 👈 Leçon 5 (Cadenas)
      [0, 1, 1, 0], 
      [0, 1, 1, 0],
      [0, 1, 1, 0],
      [0, 106, 1, 0], // 👈 Leçon 6 (Cadenas)
      [0, 0, 0, 0],
      // --- Lettre D ---
      [1, 1, 1, 0],
      [1, 0, 0, 1],
      [1, 0, 0, 1], 
      [1, 0, 0, 1],
      [1, 1, 1, 0],
      [0, 0, 0, 0],
      // --- Lettre R ---
      [1, 1, 1, 0],
      [1, 0, 0, 1],
      [1, 1, 1, 0], 
      [1, 0, 1, 0],
      [1, 0, 0, 1],
      [0, 0, 0, 0],
      // --- Lettre A ---
      [0, 1, 1, 0], 
      [1, 0, 0, 1],
      [1, 1, 1, 1],
      [1, 0, 0, 1],
      [1, 0, 0, 1], 
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 40),
      reverse: true, // Attention : avec "reverse: true", tu démarres le scroll au bas du "A"
      itemCount: fidraMatrix.length,
      itemBuilder: (context, index) {
        final row = fidraMatrix[fidraMatrix.length - 1 - index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0), 
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center, 
            children: row.map((cell) {
              
              if (cell == 0) {
                return const SizedBox(width: 60, height: 50); 
              }

              // Est-ce une étoile/niveau ? (Tous les nombres >= 100)
              bool isLevel = cell >= 100;
              int levelNumber = isLevel ? cell - 100 : 0;

              return GestureDetector(
                onTap: () {
                  // Si c'est un niveau valide (1, 2 ou 3), on lance la leçon correspondante !
                  if (levelNumber == 1) {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => ExerciseScreen(lessonTasks: lesson1Tasks)));
                  } else if (levelNumber == 2) {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => ExerciseScreen(lessonTasks: lesson2Tasks)));
                  } else if (levelNumber == 3) {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => ExerciseScreen(lessonTasks: lesson3Tasks)));
                  } else if (levelNumber > 3) {
                    // Si on clique sur 4, 5 ou 6 (cadenas), on affiche un petit message
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Cette leçon arrive bientôt !", style: TextStyle(fontWeight: FontWeight.bold)),
                        backgroundColor: AppColors.tealBlue,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: isLevel && levelNumber > 3 ? Colors.grey : AppColors.accentYellow, // Les niveaux verrouillés sont gris
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.2), offset: const Offset(0, 4), blurRadius: 4)
                    ],
                  ),
                  child: isLevel
                      ? Icon(
                          levelNumber <= 3 ? Icons.star : Icons.lock, // Étoile pour 1-2-3, Cadenas pour 4-5-6
                          color: AppColors.tealBlue, 
                          size: 30
                        )
                      : null, 
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}