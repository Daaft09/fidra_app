import 'package:flutter/material.dart';

enum PreDrawnShape {
  none,
  topHalfCircle,
  centerSquare, // 🌟 NOUVEAU : Pour le carré jaune au milieu de l'écran
}

class StrokeDefinition {
  final List<Offset> targetPoints; 
  final IconData arrowIcon;
  final bool isCurve;
  final List<Offset>? obstacleDots; 

  StrokeDefinition({
    required this.targetPoints, 
    required this.arrowIcon,
    this.isCurve = false,
    this.obstacleDots,
  });
}

class QcmOption {
  final double ovalWidth;
  final double ovalHeight;
  final bool isOval; // 🌟 NOUVEAU : Permet de choisir si on veut un ovale ou un carré !

  QcmOption({
    required this.ovalWidth, 
    required this.ovalHeight, 
    this.isOval = true, // Ovale par défaut pour la Leçon 2
  });
}

class ExerciseTask {
  final String title;
  final List<StrokeDefinition> strokes;
  final PreDrawnShape preDrawnShape;
  final bool isQCM;
  final List<QcmOption>? qcmOptions;
  final int? correctOptionIndex;
  final List<List<Offset>>? backgroundStrokes; 
  final bool hasFinalYellowCircle; 

  ExerciseTask({
    required this.title, 
    this.strokes = const [], 
    this.preDrawnShape = PreDrawnShape.none,
    this.isQCM = false,
    this.qcmOptions,
    this.correctOptionIndex,
    this.backgroundStrokes,
    this.hasFinalYellowCircle = true,
  });
}

// ============================================================================
// 📚 LEÇON 1 
// ============================================================================
final List<ExerciseTask> lesson1Tasks = [
  ExerciseTask(title: "Draws a line", strokes: [StrokeDefinition(targetPoints: [const Offset(150, 100), const Offset(150, 400)], arrowIcon: Icons.arrow_downward)]),
  ExerciseTask(title: "Draws the parallel lines", strokes: [StrokeDefinition(targetPoints: [const Offset(60, 180), const Offset(300, 180)], arrowIcon: Icons.arrow_forward), StrokeDefinition(targetPoints: [const Offset(300, 350), const Offset(60, 350)], arrowIcon: Icons.arrow_back)]),
  ExerciseTask(title: "Draws the diagonal lines", strokes: [StrokeDefinition(targetPoints: [const Offset(60, 300), const Offset(300, 100)], arrowIcon: Icons.north_east), StrokeDefinition(targetPoints: [const Offset(300, 250), const Offset(60, 450)], arrowIcon: Icons.south_west)]),
  ExerciseTask(title: "Draws a horizontal line", strokes: [StrokeDefinition(targetPoints: [const Offset(60, 250), const Offset(300, 250)], arrowIcon: Icons.arrow_forward)]),
  ExerciseTask(title: "Draws a V shape", strokes: [StrokeDefinition(targetPoints: [const Offset(60, 150), const Offset(180, 400), const Offset(300, 150)], arrowIcon: Icons.south_east)]),
  ExerciseTask(title: "Draws an inverted V", strokes: [StrokeDefinition(targetPoints: [const Offset(60, 400), const Offset(180, 150), const Offset(300, 400)], arrowIcon: Icons.north_east)]),
  ExerciseTask(title: "Draws an X shape", strokes: [StrokeDefinition(targetPoints: [const Offset(60, 100), const Offset(300, 400)], arrowIcon: Icons.south_east), StrokeDefinition(targetPoints: [const Offset(300, 100), const Offset(60, 400)], arrowIcon: Icons.south_west)]),
  ExerciseTask(title: "Draws a diagonal line", strokes: [StrokeDefinition(targetPoints: [const Offset(60, 100), const Offset(300, 400)], arrowIcon: Icons.south_east)]),
  ExerciseTask(title: "Draws three horizontal lines", strokes: [StrokeDefinition(targetPoints: [const Offset(60, 100), const Offset(300, 100)], arrowIcon: Icons.arrow_forward), StrokeDefinition(targetPoints: [const Offset(300, 250), const Offset(60, 250)], arrowIcon: Icons.arrow_back), StrokeDefinition(targetPoints: [const Offset(60, 400), const Offset(300, 400)], arrowIcon: Icons.arrow_forward)]),
  ExerciseTask(title: "Draws three vertical lines", strokes: [StrokeDefinition(targetPoints: [const Offset(80, 100), const Offset(80, 400)], arrowIcon: Icons.arrow_downward), StrokeDefinition(targetPoints: [const Offset(180, 400), const Offset(180, 100)], arrowIcon: Icons.arrow_upward), StrokeDefinition(targetPoints: [const Offset(280, 100), const Offset(280, 400)], arrowIcon: Icons.arrow_downward)]),
  ExerciseTask(title: "Draws a square", strokes: [StrokeDefinition(targetPoints: [const Offset(80, 100), const Offset(280, 100), const Offset(280, 300), const Offset(80, 300), const Offset(80, 100)], arrowIcon: Icons.arrow_forward)]),
];

// ============================================================================
// 📚 LEÇON 2 
// ============================================================================
final List<ExerciseTask> lesson2Tasks = [
  ExerciseTask(title: "forms a curved arc\nthat curves upward.", strokes: [StrokeDefinition(targetPoints: [const Offset(60, 300), const Offset(180, 50), const Offset(300, 300)], arrowIcon: Icons.north_east, isCurve: true)]),
  ExerciseTask(title: "forms a curved arc\nthat curves downward.", strokes: [StrokeDefinition(targetPoints: [const Offset(300, 300), const Offset(180, 550), const Offset(60, 300)], arrowIcon: Icons.south_west, isCurve: true)]),
  ExerciseTask(title: "Go over the first point,\nunder the second", strokes: [StrokeDefinition(targetPoints: [const Offset(300, 250), const Offset(220, -250), const Offset(140, 750), const Offset(60, 250)], arrowIcon: Icons.north_west, isCurve: true, obstacleDots: [const Offset(220, 150), const Offset(140, 350)])]),
  ExerciseTask(title: "Go under the stitch", strokes: [StrokeDefinition(targetPoints: [const Offset(80, 200), const Offset(180, 600), const Offset(280, 200)], arrowIcon: Icons.arrow_downward, isCurve: true, obstacleDots: [const Offset(180, 320)])]),
  ExerciseTask(title: "Go over the stitch", strokes: [StrokeDefinition(targetPoints: [const Offset(280, 400), const Offset(180, 0), const Offset(80, 400)], arrowIcon: Icons.arrow_upward, isCurve: true, obstacleDots: [const Offset(180, 280)])]),
  ExerciseTask(title: "Draw the other half of the\ncircle through the points", preDrawnShape: PreDrawnShape.topHalfCircle, strokes: [StrokeDefinition(targetPoints: [const Offset(180, 400), const Offset(88, 362), const Offset(50, 270)], arrowIcon: Icons.undo, isCurve: false), StrokeDefinition(targetPoints: [const Offset(180, 400), const Offset(272, 362), const Offset(310, 270)], arrowIcon: Icons.redo, isCurve: false)]),
  ExerciseTask(title: "Draw a circle through\nthe points (clockwise)", strokes: [StrokeDefinition(targetPoints: [const Offset(310, 340), const Offset(272, 432), const Offset(180, 470), const Offset(88, 432), const Offset(50, 340), const Offset(88, 248), const Offset(180, 210), const Offset(272, 248), const Offset(310, 340)], arrowIcon: Icons.south_west, isCurve: false)]),
  ExerciseTask(title: "Draw a circle through\nthe points (counter-clockwise)", strokes: [StrokeDefinition(targetPoints: [const Offset(310, 340), const Offset(272, 248), const Offset(180, 210), const Offset(88, 248), const Offset(50, 340), const Offset(88, 432), const Offset(180, 470), const Offset(272, 432), const Offset(310, 340)], arrowIcon: Icons.north_west, isCurve: false)]),
  ExerciseTask(title: "Draw an oval by going\nunder and then over the dots", strokes: [StrokeDefinition(targetPoints: [const Offset(100, 220), const Offset(100, 420), const Offset(115, 465), const Offset(180, 500), const Offset(245, 465), const Offset(260, 420), const Offset(260, 220), const Offset(245, 175), const Offset(180, 140), const Offset(115, 175), const Offset(100, 220)], arrowIcon: Icons.arrow_downward, isCurve: false, obstacleDots: [const Offset(180, 220), const Offset(180, 420)])]),
  ExerciseTask(title: "Draw an oval by going\nunder and then over the dots", strokes: [StrokeDefinition(targetPoints: [const Offset(260, 220), const Offset(260, 420), const Offset(245, 465), const Offset(180, 500), const Offset(115, 465), const Offset(100, 420), const Offset(100, 220), const Offset(115, 175), const Offset(180, 140), const Offset(245, 175), const Offset(260, 220)], arrowIcon: Icons.arrow_downward, isCurve: false, obstacleDots: [const Offset(180, 220), const Offset(180, 420)])]),
  ExerciseTask(title: "Spot the odd one out", isQCM: true, qcmOptions: [QcmOption(ovalWidth: 40, ovalHeight: 120), QcmOption(ovalWidth: 65, ovalHeight: 120), QcmOption(ovalWidth: 65, ovalHeight: 120)], correctOptionIndex: 0),
];

// ============================================================================
// 📚 LEÇON 3 (Les formes combinées, MAINTENANT COMPLÈTE !)
// ============================================================================
final List<ExerciseTask> lesson3Tasks = [
  // EX 1 : Le "L"
  ExerciseTask(
    title: "Draw a vertical line and\nthen a horizontal line to\nform a perfect 90-\ndegree \"L\"",
    strokes: [StrokeDefinition(targetPoints: [const Offset(120, 200), const Offset(120, 400), const Offset(280, 400)], arrowIcon: Icons.arrow_downward, isCurve: false)],
  ),
  // EX 2 : Le Triangle
  ExerciseTask(
    title: "draw the third missing\nline to close the triangle.",
    backgroundStrokes: [[const Offset(180, 200), const Offset(280, 400), const Offset(80, 400)]],
    hasFinalYellowCircle: false,
    strokes: [StrokeDefinition(targetPoints: [const Offset(80, 400), const Offset(180, 200)], arrowIcon: Icons.north_east, isCurve: false, obstacleDots: [const Offset(280, 400)])],
  ),
  // EX 3 : Le V (Avec la FLÈCHE normale au lieu du doigt)
  ExerciseTask(
    title: "connect the three dots.",
    backgroundStrokes: [[const Offset(80, 200), const Offset(280, 200)]],
    hasFinalYellowCircle: false,
    strokes: [StrokeDefinition(targetPoints: [const Offset(80, 200), const Offset(180, 400), const Offset(280, 200)], arrowIcon: Icons.south_east, isCurve: false)], // 👈 FLÈCHE CHANGÉE ICI
  ),
  // EX 4 : Le Carré (1 trait manquant)
  ExerciseTask(
    title: "Draw the fourth side.",
    backgroundStrokes: [[const Offset(80, 200), const Offset(280, 200), const Offset(280, 400), const Offset(80, 400)]],
    hasFinalYellowCircle: false,
    strokes: [StrokeDefinition(targetPoints: [const Offset(80, 400), const Offset(80, 200)], arrowIcon: Icons.arrow_upward, isCurve: false, obstacleDots: [const Offset(280, 200), const Offset(280, 400)])],
  ),
  // EX 5 : Le Carré en un coup
  ExerciseTask(
    title: "draw a square in one go",
    hasFinalYellowCircle: false,
    strokes: [StrokeDefinition(targetPoints: [const Offset(80, 400), const Offset(280, 400), const Offset(280, 200), const Offset(80, 200), const Offset(80, 400)], arrowIcon: Icons.arrow_forward, isCurve: false)],
  ),

  // =======================================
  // 🌟 NOUVEAU : EXERCICE 6 (QCM Carré Déformé)
  // =======================================
  ExerciseTask(
    title: "Click on the distorted\nsquare.",
    isQCM: true,
    qcmOptions: [
      QcmOption(ovalWidth: 100, ovalHeight: 80, isOval: false), // 👈 0 : L'intrus (un peu trop large !)
      QcmOption(ovalWidth: 80, ovalHeight: 80, isOval: false),  // 1 : Carré parfait
      QcmOption(ovalWidth: 80, ovalHeight: 80, isOval: false),  // 2 : Carré parfait
    ],
    correctOptionIndex: 0, 
  ),

  // =======================================
  // 🌟 NOUVEAU : EXERCICE 7 (Carré Autour)
  // =======================================
  ExerciseTask(
    title: "Draw a small square\nperfectly centered inside it,\nwithout touching the edges.",
    preDrawnShape: PreDrawnShape.centerSquare, // 👈 Affiche le carré jaune au milieu
    hasFinalYellowCircle: false,
    strokes: [
      StrokeDefinition(
        // Fait le tour du grand carré en passant par les 4 coins
        targetPoints: [const Offset(80, 400), const Offset(80, 200), const Offset(280, 200), const Offset(280, 400), const Offset(80, 400)], 
        arrowIcon: Icons.arrow_upward, 
        isCurve: false, 
      ),
    ],
  ),

  // =======================================
  // 🌟 NOUVEAU : EXERCICE 8 (Grand Rectangle)
  // =======================================
  ExerciseTask(
    title: "Draw a very wide,\nperfectly shaped rectangle.",
    hasFinalYellowCircle: false,
    strokes: [
      StrokeDefinition(
        targetPoints: [const Offset(260, 450), const Offset(100, 450), const Offset(100, 150), const Offset(260, 150), const Offset(260, 450)], 
        arrowIcon: Icons.arrow_back, // La flèche pointe vers la gauche en bas à droite
        isCurve: false, 
      ),
    ],
  ),

  // =======================================
  // 🌟 NOUVEAU : EXERCICE 9 (Losange / Rhombus)
  // =======================================
  ExerciseTask(
    title: "diagonal lines that must\nintersect and close perfectly.",
    hasFinalYellowCircle: false,
    strokes: [
      StrokeDefinition(
        // Part du Haut, va à Droite, Bas, Gauche, Haut.
        targetPoints: [const Offset(180, 150), const Offset(280, 300), const Offset(180, 450), const Offset(80, 300), const Offset(180, 150)], 
        arrowIcon: Icons.south_east, // Comme sur l'image, la flèche est en haut et pointe vers la droite !
        isCurve: false, 
      ),
    ],
  ),
];