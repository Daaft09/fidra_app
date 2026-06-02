import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';

class BossCanvas extends StatefulWidget {
  final int requiredStrokes; // Le nombre de traits nécessaires
  final Function(List<List<Offset>>) onDrawingFinished;

  const BossCanvas({
    super.key,
    this.requiredStrokes = 5, // On demandera 5 gouttes par défaut
    required this.onDrawingFinished,
  });

  @override
  State<BossCanvas> createState() => _BossCanvasState();
}

class _BossCanvasState extends State<BossCanvas> {
  // Cette fois on a une liste (toutes les gouttes) qui contient des listes (les points d'une goutte)
  List<List<Offset>> completedStrokes = [];
  List<Offset> currentStroke = [];
  bool isDrawingEnabled = true;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (details) {
        if (!isDrawingEnabled) return;
        setState(() {
          currentStroke = [details.localPosition]; // Début d'une nouvelle goutte
        });
      },
      onPanUpdate: (details) {
        if (!isDrawingEnabled) return;
        setState(() {
          currentStroke.add(details.localPosition); // On allonge la goutte
        });
      },
      onPanEnd: (details) {
        if (!isDrawingEnabled || currentStroke.isEmpty) return;
        
        setState(() {
          // On sauvegarde la goutte terminée
          completedStrokes.add(List.from(currentStroke));
          currentStroke = []; // On vide le pinceau pour la suivante

          // Si le joueur a dessiné assez de gouttes, on valide !
          if (completedStrokes.length >= widget.requiredStrokes) {
            isDrawingEnabled = false;
            widget.onDrawingFinished(completedStrokes);
          }
        });
      },
      child: CustomPaint(
        size: Size.infinite,
        painter: BossPainter(
          completedStrokes: completedStrokes,
          currentStroke: currentStroke,
        ),
      ),
    );
  }
}

// Le Peintre qui sait dessiner plusieurs traits
class BossPainter extends CustomPainter {
  final List<List<Offset>> completedStrokes;
  final List<Offset> currentStroke;

  BossPainter({
    required this.completedStrokes,
    required this.currentStroke,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paintLine = Paint()
      ..color = AppColors.accentYellow.withOpacity(0.8)
      ..strokeWidth = 4.0 // Un peu plus fin pour la pluie
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // 1. Dessiner toutes les gouttes déjà terminées
    for (var stroke in completedStrokes) {
      if (stroke.length > 1) {
        final path = Path();
        path.moveTo(stroke.first.dx, stroke.first.dy);
        for (int i = 1; i < stroke.length; i++) {
          path.lineTo(stroke[i].dx, stroke[i].dy);
        }
        canvas.drawPath(path, paintLine);
      }
    }

    // 2. Dessiner la goutte en cours de tracé sous le doigt
    if (currentStroke.length > 1) {
      final path = Path();
      path.moveTo(currentStroke.first.dx, currentStroke.first.dy);
      for (int i = 1; i < currentStroke.length; i++) {
        path.lineTo(currentStroke[i].dx, currentStroke[i].dy);
      }
      canvas.drawPath(path, paintLine);
    }
  }

  @override
  bool shouldRepaint(covariant BossPainter oldDelegate) {
    return true; // Rafraîchissement constant
  }
}