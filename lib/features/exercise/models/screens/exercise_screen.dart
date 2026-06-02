import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';

import 'package:fidra_app/features/exercise/models/exercise_model.dart';
import 'package:fidra_app/features/exercise/models/screens/widgets/drawing_canvas.dart';

class ExerciseScreen extends StatefulWidget {
  // 🌟 C'EST ICI QUE TOUT SE JOUE : On accepte la leçon envoyée par l'accueil !
  final List<ExerciseTask> lessonTasks; 

  const ExerciseScreen({super.key, required this.lessonTasks});

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  late List<ExerciseTask> activeLesson; 

  @override
  void initState() {
    super.initState();
    // 🌟 On charge la leçon reçue dans notre moteur
    activeLesson = widget.lessonTasks; 
  }

  int currentTaskIndex = 0; 
  int currentStrokeIndex = 0; 
  
  List<List<Offset>> completedStrokes = []; 
  List<Offset> currentActiveStroke = []; 

  bool isDrawing = false;
  int currentSegmentIndex = 0; 
  double segmentProgress = 0.0; 

  int? selectedQcmIndex;
  bool hasAnsweredQcm = false;

  bool get isTaskFinished {
    if (activeLesson[currentTaskIndex].isQCM) {
      return selectedQcmIndex != null && selectedQcmIndex == activeLesson[currentTaskIndex].correctOptionIndex;
    }
    return completedStrokes.length == activeLesson[currentTaskIndex].strokes.length;
  }

  void _nextExercise() {
    if (currentTaskIndex < activeLesson.length - 1) {
      setState(() {
        currentTaskIndex++;
        completedStrokes.clear();
        currentActiveStroke.clear();
        currentStrokeIndex = 0;
        isDrawing = false;
        currentSegmentIndex = 0; 
        segmentProgress = 0.0;
        
        selectedQcmIndex = null;
        hasAnsweredQcm = false;
      });
    } else {
      // 🌟 FIN DE LA LEÇON : On retourne à l'écran d'accueil avec un pop()
      Navigator.of(context).pop();
    }
  }

  Future<void> _showQuitPopup() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: AppColors.tealBlue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Are you really going to leave after spending so much time practicing ? :(", textAlign: TextAlign.center, style: TextStyle(color: AppColors.textWhite, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 30),
                SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppColors.backgroundPurple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))), onPressed: () => Navigator.of(dialogContext).pop(), child: const Text("Continue", style: TextStyle(color: AppColors.accentYellow, fontSize: 18, fontWeight: FontWeight.bold)))),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () { 
                    Navigator.of(dialogContext).pop(); 
                    Navigator.of(context).pop(); // 🌟 QUITTE L'EXERCICE ET RETOURNE À L'ACCUEIL
                  }, 
                  child: const Text("Leave", style: TextStyle(color: Color(0xFF9E2A2B), fontSize: 18, fontWeight: FontWeight.bold))
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentTask = activeLesson[currentTaskIndex];
    final progress = (currentTaskIndex + 1) / activeLesson.length;

    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(value: progress, backgroundColor: Colors.white24, valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accentYellow), minHeight: 12),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(icon: const Icon(Icons.close, color: Colors.grey, size: 36), onPressed: _showQuitPopup),
                  Expanded(child: Text(currentTask.title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey, fontSize: 18, fontWeight: FontWeight.bold))),
                  Image.asset('assets/images/potion.png', width: 32, height: 32),
                ],
              ),
            ),

            // ===============================================================
            // LE MOTEUR HYBRIDE
            // ===============================================================
            if (currentTask.isQCM)
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(currentTask.qcmOptions!.length, (index) {
                    final option = currentTask.qcmOptions![index];
                    bool isCorrect = index == currentTask.correctOptionIndex;
                    
                    Color bgColor = AppColors.tealBlue;
                    if (hasAnsweredQcm) {
                       if (isCorrect) {
                         bgColor = const Color(0xFFB0B0B0); 
                       } else {
                         bgColor = const Color(0xFF9E2A2B); 
                       }
                    }

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          hasAnsweredQcm = true;
                          selectedQcmIndex = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        height: 130,
                        decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
                        child: Center(
                          child: Container(
                            width: option.ovalWidth, height: option.ovalHeight,
                            decoration: BoxDecoration(
                              color: Colors.black, 
                              borderRadius: option.isOval 
                                  ? BorderRadius.all(Radius.elliptical(option.ovalWidth, option.ovalHeight))
                                  : BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              )
            else
              Expanded(
                child: Center(
                  child: GestureDetector(
                    onPanStart: (details) {
                      if (isTaskFinished) return;
                      Offset startPoint = currentTask.strokes[currentStrokeIndex].targetPoints.first;
                      
                      if ((details.localPosition - startPoint).distance < 80) {
                        setState(() {
                          isDrawing = true;
                          currentSegmentIndex = 0; 
                          segmentProgress = 0.0;
                          currentActiveStroke = [startPoint]; 
                        });
                      }
                    },
                    onPanUpdate: (details) {
                      if (!isDrawing || isTaskFinished) return;

                      var strokeDef = currentTask.strokes[currentStrokeIndex];
                      var targetPoints = strokeDef.targetPoints;
                      Offset finger = details.localPosition; 

                      if (strokeDef.isCurve) {
                        Offset p0 = targetPoints[0];
                        Offset p1 = targetPoints[1];
                        Offset p2 = targetPoints[2];
                        Offset? p3 = targetPoints.length > 3 ? targetPoints[3] : null; 

                        double bestT = segmentProgress;
                        double minDistance = double.infinity;

                        for (double checkT = segmentProgress; checkT <= (segmentProgress + 0.15).clamp(0.0, 1.0); checkT += 0.02) {
                          double u = 1 - checkT;
                          Offset curvePoint;
                          
                          if (p3 == null) {
                            curvePoint = Offset(
                              u * u * p0.dx + 2 * u * checkT * p1.dx + checkT * checkT * p2.dx,
                              u * u * p0.dy + 2 * u * checkT * p1.dy + checkT * checkT * p2.dy
                            );
                          } else {
                            curvePoint = Offset(
                              u*u*u * p0.dx + 3*u*u*checkT * p1.dx + 3*u*checkT*checkT * p2.dx + checkT*checkT*checkT * p3.dx,
                              u*u*u * p0.dy + 3*u*u*checkT * p1.dy + 3*u*checkT*checkT * p2.dy + checkT*checkT*checkT * p3.dy
                            );
                          }

                          double dist = (finger - curvePoint).distance;
                          if (dist < minDistance) {
                            minDistance = dist;
                            bestT = checkT;
                          }
                        }

                        if (minDistance < 80) {
                          setState(() {
                            currentActiveStroke.add(finger);
                            if (bestT > segmentProgress) segmentProgress = bestT;
                            
                            if (segmentProgress >= 0.96 || (finger - targetPoints.last).distance < 40) {
                               completedStrokes.add(List.from(currentActiveStroke));
                               currentActiveStroke.clear();
                               currentStrokeIndex++;
                               isDrawing = false;
                            }
                          });
                        }
                      } 
                      else {
                        if (currentSegmentIndex >= targetPoints.length - 1) return;
                        Offset pointA = targetPoints[currentSegmentIndex];
                        Offset pointB = targetPoints[currentSegmentIndex + 1];

                        double dx = pointB.dx - pointA.dx;
                        double dy = pointB.dy - pointA.dy;
                        double len2 = dx * dx + dy * dy;
                        double t = 0;
                        if (len2 > 0) t = ((finger.dx - pointA.dx) * dx + (finger.dy - pointA.dy) * dy) / len2;
                        
                        Offset projection = Offset(pointA.dx + t * dx, pointA.dy + t * dy);
                        double distanceToLine = (finger - projection).distance;

                        if (distanceToLine < 80 && t > segmentProgress - 0.05 && t <= 1.1) {
                          setState(() {
                            currentActiveStroke.add(finger);
                            if (t > segmentProgress) segmentProgress = t;

                            if (segmentProgress >= 0.92 || (finger - pointB).distance < 40) {
                              segmentProgress = 0.0;
                              currentSegmentIndex++;
                              if (currentSegmentIndex >= targetPoints.length - 1) {
                                completedStrokes.add(List.from(currentActiveStroke));
                                currentActiveStroke.clear();
                                currentStrokeIndex++;
                                isDrawing = false;
                              }
                            }
                          });
                        }
                      }
                    },
                    onPanEnd: (details) {
                      if (isDrawing) {
                        setState(() {
                          isDrawing = false;
                          currentActiveStroke.clear();
                        });
                      }
                    },
                    child: SizedBox(
                      width: 360,
                      height: 550,
                      child: Stack(
                        children: [
                          if (currentTask.preDrawnShape == PreDrawnShape.topHalfCircle)
                            Positioned(
                              left: 60, top: 150, 
                              child: Container(width: 240, height: 120, decoration: const BoxDecoration(color: AppColors.accentYellow, borderRadius: BorderRadius.only(topLeft: Radius.circular(120), topRight: Radius.circular(120)))),
                            ),

                          if (currentTask.preDrawnShape == PreDrawnShape.centerSquare)
                            Positioned(
                              left: 120, top: 240, 
                              child: Container(width: 120, height: 120, decoration: BoxDecoration(color: AppColors.accentYellow, borderRadius: BorderRadius.circular(8))),
                            ),

                          if (currentTask.backgroundStrokes != null)
                            CustomPaint(
                              painter: UniversalDrawingPainter(completedStrokes: currentTask.backgroundStrokes!, currentActiveStroke: []),
                              size: const Size(360, 550),
                            ),

                          CustomPaint(
                            painter: UniversalDrawingPainter(completedStrokes: completedStrokes, currentActiveStroke: currentActiveStroke),
                            size: const Size(360, 550),
                          ),

                          for (int strokeIdx = 0; strokeIdx < currentTask.strokes.length; strokeIdx++)
                            if (strokeIdx >= currentStrokeIndex) ...[
                              if (currentTask.strokes[strokeIdx].isCurve && currentTask.strokes[strokeIdx].targetPoints.length == 3 && currentTask.strokes[strokeIdx].obstacleDots == null)
                                Positioned(
                                  left: ((currentTask.strokes[strokeIdx].targetPoints.first.dx + currentTask.strokes[strokeIdx].targetPoints.last.dx) / 2) - 12,
                                  top: ((currentTask.strokes[strokeIdx].targetPoints.first.dy + currentTask.strokes[strokeIdx].targetPoints.last.dy) / 2) - 20,
                                  child: const Text("X", style: TextStyle(color: Colors.white38, fontSize: 32, fontWeight: FontWeight.bold)),
                                ),
                              
                              if (currentTask.strokes[strokeIdx].obstacleDots != null)
                                for (var dot in currentTask.strokes[strokeIdx].obstacleDots!)
                                  Positioned(
                                    left: dot.dx - 17.5, top: dot.dy - 17.5,
                                    child: Container(width: 35, height: 35, decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: AppColors.backgroundPurple, width: 3))),
                                  ),

                              if (currentTask.strokes[strokeIdx].obstacleDots == null && !currentTask.strokes[strokeIdx].isCurve)
                                for (int i = 1; i < currentTask.strokes[strokeIdx].targetPoints.length - 1; i++)
                                  Positioned(
                                    left: currentTask.strokes[strokeIdx].targetPoints[i].dx - 17.5, 
                                    top: currentTask.strokes[strokeIdx].targetPoints[i].dy - 17.5,
                                    child: Container(width: 35, height: 35, decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: AppColors.backgroundPurple, width: 3))),
                                  ),
                                  
                              Builder(
                                builder: (context) {
                                  bool drawAsYellow = currentTask.hasFinalYellowCircle;
                                  double size = drawAsYellow ? 50 : 35;
                                  Color dotColor = drawAsYellow ? AppColors.accentYellow : Colors.white;
                                  Border? border = drawAsYellow ? null : Border.all(color: AppColors.backgroundPurple, width: 3);

                                  return Positioned(
                                    left: currentTask.strokes[strokeIdx].targetPoints.last.dx - (size / 2), 
                                    top: currentTask.strokes[strokeIdx].targetPoints.last.dy - (size / 2),
                                    child: Container(width: size, height: size, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle, border: border)),
                                  );
                                }
                              ),
                            ],

                          for (int i = 0; i < completedStrokes.length; i++)
                            Positioned(left: completedStrokes[i].last.dx - 35, top: completedStrokes[i].last.dy - 35, child: _buildArrow(currentTask.strokes[i].arrowIcon)),

                          if (currentStrokeIndex < currentTask.strokes.length)
                            Positioned(
                              left: (currentActiveStroke.isNotEmpty ? currentActiveStroke.last.dx : currentTask.strokes[currentStrokeIndex].targetPoints.first.dx) - 35,
                              top: (currentActiveStroke.isNotEmpty ? currentActiveStroke.last.dy : currentTask.strokes[currentStrokeIndex].targetPoints.first.dy) - 35,
                              child: _buildArrow(currentTask.strokes[currentStrokeIndex].arrowIcon),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

            if (isTaskFinished)
              Container(
                width: double.infinity, padding: const EdgeInsets.all(30),
                decoration: const BoxDecoration(color: AppColors.tealBlue, borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30))),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.backgroundPurple, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                  onPressed: _nextExercise,
                  child: const Text("Continue", style: TextStyle(color: AppColors.accentYellow, fontSize: 22, fontWeight: FontWeight.bold)),
                ),
              ),
            
            if (!isTaskFinished) const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }

  Widget _buildArrow(IconData icon) {
    return Container(
      width: 70, height: 70,
      decoration: BoxDecoration(color: AppColors.accentYellow, shape: BoxShape.circle, border: Border.all(color: AppColors.backgroundPurple, width: 2)),
      child: Icon(icon, color: Colors.black87, size: 40),
    );
  }
}