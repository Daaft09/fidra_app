import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/models/screens/home_screen.dart';
import 'package:fidra_app/features/onboarding/screens/notification_screen.dart'; // 👈 Ajoute ceci

class QuestionModel {
  final String text;
  final List<OptionModel> options;
  QuestionModel({required this.text, required this.options});
}

class OptionModel {
  final String label;
  final IconData? icon; // 👈 L'icône a un "?" car elle n'est plus obligatoire !
  final String? subLabel; // 👈 Nouveau : un sous-titre optionnel pour la Question 4
  OptionModel({required this.label, this.icon, this.subLabel});
}

class QuestionnaireScreen extends StatefulWidget {
  const QuestionnaireScreen({super.key});

  @override
  State<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
  int currentQuestionIndex = 0;

  // --- LA LISTE DE TOUTES TES QUESTIONS ---
  final List<QuestionModel> questions = [
    // QUESTION 1
    QuestionModel(
      text: "How did you figure me out ?",
      options: [
        OptionModel(label: "Instagram", icon: Icons.camera_alt_outlined),
        OptionModel(label: "Youtube", icon: Icons.play_circle_outline),
        OptionModel(label: "Tiktok", icon: Icons.music_note),
        OptionModel(label: "Family or Friends", icon: Icons.people_outline),
        OptionModel(label: "By research", icon: Icons.search),
        OptionModel(label: "Others", icon: Icons.grid_view),
      ],
    ),
    // QUESTION 2
    QuestionModel(
      text: "What brought you here to learn how to draw ?",
      options: [
        OptionModel(label: "Hobby", icon: Icons.schedule),
        OptionModel(label: "Learn a new skill", icon: Icons.draw_outlined),
        OptionModel(label: "Use my time wisely", icon: Icons.psychology_outlined),
        OptionModel(label: "Drawing with loved ones", icon: Icons.diversity_3),
        OptionModel(label: "By curiosity", icon: Icons.explore_outlined),
        OptionModel(label: "Others", icon: Icons.grid_view),
      ],
    ),
    // QUESTION 3 (Sans icônes)
    QuestionModel(
      text: "Do you already have some basic drawing skills ?",
      options: [
        OptionModel(label: "I have never\ndrawn"), // Le \n permet d'aller à la ligne
        OptionModel(label: "I can only draw\nstick figures"),
        OptionModel(label: "I can draw a few\ndecent things"),
        OptionModel(label: "I can draw anything\ncorrectly"),
        OptionModel(label: "I draw in great\ndetail"),
        OptionModel(label: "I can draw with\nmy eyes closed"),
      ],
    ),
    // QUESTION 4 (Avec sous-titres)
    QuestionModel(
      text: "How much time are you willing to devote to your goal ?",
      options: [
        OptionModel(label: "5 min/day", subLabel: "Soft"),
        OptionModel(label: "10 min/day", subLabel: "Fluid"),
        OptionModel(label: "15 min/day", subLabel: "Sharp"),
        OptionModel(label: "20 min/day", subLabel: "Passionate"), 
      ],
    ),
  ];

  void handleAnswer() {
    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++; 
      } else {
        // Une fois la question 4 passée, on va au Menu Principal !
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const NotificationScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(32.0),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, 
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 1.0, 
                ),
                itemCount: currentQuestion.options.length,
                itemBuilder: (context, index) {
                  final option = currentQuestion.options[index];
                  return GestureDetector(
                    onTap: handleAnswer, 
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.tealBlue,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // On affiche l'icône SEULEMENT si elle existe
                          if (option.icon != null) ...[
                            Icon(option.icon, color: AppColors.backgroundPurple, size: 40),
                            const SizedBox(height: 12),
                          ],
                          
                          // Le texte principal
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text(
                              option.label,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // On affiche le sous-titre SEULEMENT s'il existe (pour la Q4)
                          if (option.subLabel != null) ...[
                            const SizedBox(height: 16),
                            Text(
                              option.subLabel!,
                              style: TextStyle(
                                color: AppColors.backgroundPurple.withOpacity(0.8), // Texte foncé comme sur ta maquette
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ]
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // La mascotte et sa bulle restent identiques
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
                      child: Text(
                        currentQuestion.text,
                        style: const TextStyle(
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