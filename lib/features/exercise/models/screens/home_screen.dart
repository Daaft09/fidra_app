import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/models/screens/create_screen.dart';
import 'package:fidra_app/features/exercise/models/screens/leaderboard_screen.dart';
import 'package:fidra_app/features/exercise/models/exercise_model.dart';
import 'package:fidra_app/features/exercise/models/screens/exercise_screen.dart';
import 'package:fidra_app/widgets/custom_bottom_nav.dart';
import 'package:fidra_app/features/exercise/models/screens/quests_screen.dart'; 
import 'package:fidra_app/features/exercise/models/screens/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int unlockedLevel = 1;
  List<String> activeDays = []; 
  // 🌟 NOUVEAU : La variable pour ton encrier !
  int currentStreak = 0; 

  @override
  void initState() {
    super.initState();
    _loadProgress(); 
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> savedDays = prefs.getStringList('activeDays') ?? [];
    
    int calcCurrentStreak = 0;

    // 🌟 NOUVEAU : LE MOTEUR DE SÉRIE ACTUELLE
    if (savedDays.isNotEmpty) {
      // 1. On transforme les textes en dates et on les trie de la plus RÉCENTE à la plus ANCIENNE
      List<DateTime> dates = savedDays.map((d) => DateTime.parse(d)).toList();
      dates.sort((a, b) => b.compareTo(a)); 

      DateTime now = DateTime.now();
      DateTime today = DateTime(now.year, now.month, now.day);
      DateTime yesterday = today.subtract(const Duration(days: 1));

      // 2. On regarde la dernière fois que tu as joué
      DateTime lastPlayed = dates.first;

      // 3. Ta série est toujours "en vie" uniquement si tu as joué AUJOURD'HUI ou HIER
      if (lastPlayed.isAtSameMomentAs(today) || lastPlayed.isAtSameMomentAs(yesterday)) {
        calcCurrentStreak = 1;
        for (int i = 0; i < dates.length - 1; i++) {
          int diff = dates[i].difference(dates[i + 1]).inDays;
          if (diff == 1) {
            calcCurrentStreak++; // C'était le jour d'avant, la série continue !
          } else if (diff == 0) {
            continue; // (Sécurité si une date est en double)
          } else {
            break; // Il y a eu un trou de plus d'un jour, la série s'arrête là !
          }
        }
      }
    }

    setState(() {
      unlockedLevel = prefs.getInt('unlockedLevel') ?? 1;
      activeDays = savedDays; 
      currentStreak = calcCurrentStreak; // 👈 On met à jour l'écran avec le vrai chiffre !
    });
  }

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
          Expanded(
            child: GestureDetector(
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
                    const Flexible( 
                      child: Text(
                        "Tiana",
                        style: TextStyle(color: AppColors.textWhite, fontSize: 20, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          Row(
            children: [
              Image.asset('assets/images/encrier.png', width: 28, height: 28),
              const SizedBox(width: 8),
              // 🌟 NOUVEAU : On affiche ta série actuelle à la place du 77 !
              Text(
                "$currentStreak", 
                style: const TextStyle(color: AppColors.textWhite, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildDailyGoal() {
    final daysLabels = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    
    DateTime now = DateTime.now();
    DateTime monday = now.subtract(Duration(days: now.weekday - 1));

    List<bool> statuses = [];
    
    for (int i = 0; i < 7; i++) {
      DateTime currentDay = monday.add(Duration(days: i));
      String dayStr = "${currentDay.year}-${currentDay.month.toString().padLeft(2, '0')}-${currentDay.day.toString().padLeft(2, '0')}";
      statuses.add(activeDays.contains(dayStr));
    }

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
              
              bool isToday = (index == now.weekday - 1); 

              return Column(
                children: [
                  Text(daysLabels[index], style: const TextStyle(color: AppColors.backgroundPurple, fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Container(
                    width: 30, height: 45,
                    decoration: BoxDecoration(
                      color: statuses[index] ? AppColors.accentYellow : Colors.red.shade800,
                      borderRadius: BorderRadius.circular(15),
                      border: isToday ? Border.all(color: Colors.white70, width: 2) : null,
                    ),
                    child: Align(
                      alignment: statuses[index] ? Alignment.topCenter : Alignment.bottomCenter,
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
      [11, 11, 11, 101], 
      [11, 0, 0, 0],
      // 🌟 CORRECTION ICI : La barre du milieu est un chemin continu menant à l'étoile 2 à la fin !
      [11, 11, 102, 0], 
      [12, 0, 0, 0],
      [103, 0, 0, 0], 
      [0, 0, 0, 0],
      // --- Lettre I ---
      [0, 105, 1, 0], 
      [0, 1, 1, 0], 
      [0, 1, 1, 0],
      [0, 1, 1, 0],
      [0, 106, 1, 0], 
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
      itemCount: fidraMatrix.length,
      itemBuilder: (context, index) {
        final row = fidraMatrix[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0), 
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center, 
            children: row.map((cell) {
              
              if (cell == 0) return const SizedBox(width: 60, height: 50); 

              bool isLevel = cell >= 100;
              int levelNumber = isLevel ? cell - 100 : 0;
              bool isUnlockedLevel = isLevel && levelNumber <= unlockedLevel;

              bool isPath = cell > 0 && cell < 100;
              bool isPathUnlocked = false;
              if (isPath) {
                if (cell == 1) {
                  isPathUnlocked = false; 
                } else {
                  int targetLevel = cell - 9; 
                  isPathUnlocked = unlockedLevel >= targetLevel; 
                }
              }

              return GestureDetector(
                onTap: () async { 
                  if (isLevel && isUnlockedLevel && levelNumber <= 3) {
                    List<ExerciseTask> tasksToLoad = levelNumber == 1 ? lesson1Tasks : (levelNumber == 2 ? lesson2Tasks : lesson3Tasks);
                    final result = await Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => ExerciseScreen(lessonTasks: tasksToLoad, lessonId: levelNumber))
                    );
                    if (result == true) _loadProgress();

                  } else if (isLevel && !isUnlockedLevel && levelNumber <= 3) {
                     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Termine la leçon précédente d'abord !"), backgroundColor: AppColors.tealBlue, duration: Duration(seconds: 2)));
                  } else if (isLevel && levelNumber > 3) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Cette leçon arrive bientôt !"), backgroundColor: AppColors.tealBlue, duration: Duration(seconds: 2)));
                  }
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: isLevel 
                        ? (isUnlockedLevel && levelNumber <= 3 ? AppColors.accentYellow : Colors.grey)
                        : (isPathUnlocked ? AppColors.accentYellow : Colors.grey), 
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), offset: const Offset(0, 4), blurRadius: 4)],
                  ),
                  child: isLevel
                      ? Icon(
                          isUnlockedLevel ? Icons.star : Icons.lock, 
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