import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';

class UniversalDrawingPainter extends CustomPainter {
  final List<List<Offset>> completedStrokes;
  final List<Offset> currentActiveStroke;

  UniversalDrawingPainter({required this.completedStrokes, required this.currentActiveStroke});

  @override
  void paint(Canvas canvas, Size size) {
    final pathPaint = Paint()
      ..color = AppColors.accentYellow
      ..strokeWidth = 45 
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    // 1. Dessiner tous les traits déjà validés
    for (var stroke in completedStrokes) {
      if (stroke.isNotEmpty) {
        final p = Path()..moveTo(stroke.first.dx, stroke.first.dy);
        for (int i = 1; i < stroke.length; i++) {
          p.lineTo(stroke[i].dx, stroke[i].dy);
        }
        canvas.drawPath(p, pathPaint);
      }
    }

    // 2. Dessiner le trait en cours (sous le doigt de l'utilisateur)
    if (currentActiveStroke.isNotEmpty) {
      final p = Path()..moveTo(currentActiveStroke.first.dx, currentActiveStroke.first.dy);
      for (int i = 1; i < currentActiveStroke.length; i++) {
        p.lineTo(currentActiveStroke[i].dx, currentActiveStroke[i].dy);
      }
      canvas.drawPath(p, pathPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}