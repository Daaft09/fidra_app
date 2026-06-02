import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';

class QcmWidget extends StatefulWidget {
  final Function(int) onResult;

  const QcmWidget({super.key, required this.onResult});

  @override
  State<QcmWidget> createState() => _QcmWidgetState();
}

class _QcmWidgetState extends State<QcmWidget> {
  int? selectedIndex;
  bool hasAnswered = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Option 1 : Droite (Bleu canard)
        _buildOption(index: 0, color: AppColors.tealBlue, rotationAngle: 0.0, isCorrect: false),
        const SizedBox(height: 24),
        
        // Option 2 : Droite (Rouge erreur)
        _buildOption(index: 1, color: AppColors.errorRed, rotationAngle: 0.0, isCorrect: false),
        const SizedBox(height: 24),
        
        // Option 3 : L'INTRUS incliné (Vert)
        _buildOption(index: 2, color: AppColors.buttonGreen, rotationAngle: 0.08, isCorrect: true),
      ],
    );
  }

  Widget _buildOption({
    required int index,
    required Color color,
    required double rotationAngle,
    required bool isCorrect,
  }) {
    final isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        if (hasAnswered) return; // Bloque les clics supplémentaires une fois répondu
        
        setState(() {
          selectedIndex = index;
          hasAnswered = true;
        });
        
        // On envoie directement le score au cerveau (100% si c'est le bon, 0% sinon)
        widget.onResult(isCorrect ? 100 : 0);
      },
      child: Transform.rotate(
        angle: rotationAngle, // C'est ici qu'on incline légèrement le bouton !
        child: Container(
          width: 260,
          height: 64,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(32),
            // Si on clique dessus, on affiche une bordure jaune pour montrer la sélection
            border: isSelected
                ? Border.all(color: AppColors.accentYellow, width: 4)
                : Border.all(color: Colors.transparent, width: 4),
          ),
          child: Center(
            // La ligne sombre à l'intérieur du bouton (comme sur ton wireframe)
            child: Container(
              width: 200,
              height: 8,
              decoration: BoxDecoration(
                color: AppColors.backgroundPurple,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ),
    );
  }
}