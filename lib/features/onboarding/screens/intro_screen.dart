import 'package:flutter/material.dart';
import 'package:fidra_app/features/onboarding/screens/questionnaire_screen.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/models/screens/home_screen.dart';

// 1. L'écran est maintenant "Stateful" (il peut se mettre à jour en direct)
class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  // 2. On crée la liste de tout ce que Fidra doit dire
  final List<String> dialogs = [
    "Hi there ! You with the golden hands ! My name is Fidra, but you can call me Fi.",
    "You can use your finger, but for a more immersive experience and learning process, use a stylus."
  ];
  
  // 3. On retient à quelle phrase on en est (0 = la première)
  int currentStep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 2),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/images/mascotte_idle.webp',
                    width: 120, // J'ai légèrement grossi l'image pour coller à ton wireframe !
                    height: 140,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.emoji_emotions, color: AppColors.textWhite, size: 80,
                    ),
                  ),
                  
                  const SizedBox(width: 16),
                  
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(color: AppColors.textWhite, width: 1.5),
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(16),
                          bottomRight: Radius.circular(16),
                          bottomLeft: Radius.circular(16),
                          topLeft: Radius.circular(4), 
                        ),
                      ),
                      // 4. L'affichage s'adapte à l'étape actuelle !
                      child: Text(
                        dialogs[currentStep], 
                        style: const TextStyle(
                          color: AppColors.textWhite,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const Spacer(flex: 3),
            
            Padding(
              padding: const EdgeInsets.only(left: 60.0, right: 32.0, bottom: 60.0), 
              child: SizedBox(
                width: double.infinity,
                height: 70,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.tealBlue,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(40),
                        right: Radius.circular(16),
                      ),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      // 5. La logique du bouton
                      if (currentStep < dialogs.length - 1) {
                        // S'il reste des phrases, on passe à la suivante
                        currentStep++;
                      } else {
                        // Si Fidra a fini de parler, on lance la suite de l'appli !
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) => const QuestionnaireScreen()),
                        );
                      }
                    });
                  },
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}