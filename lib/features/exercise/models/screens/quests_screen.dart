import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/widgets/custom_bottom_nav.dart';

class QuestsScreen extends StatefulWidget {
  const QuestsScreen({super.key});

  @override
  State<QuestsScreen> createState() => _QuestsScreenState();
}

class _QuestsScreenState extends State<QuestsScreen> {
  // --- Nos variables dynamiques pour les quêtes ---
  int weeklyMins = 0;
  int weeklySections = 0;
  int weeklyXp = 0;
  
  int dailyPerfectLesson = 0;
  int dailyLines = 0;
  int dailyMins = 0;

  @override
  void initState() {
    super.initState();
    _loadQuestsProgress();
  }

  // 🌟 Cette fonction ira lire les vrais progrès du joueur
  Future<void> _loadQuestsProgress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      weeklyMins = prefs.getInt('quest_weeklyMins') ?? 0;
      weeklySections = prefs.getInt('quest_weeklySections') ?? 0;
      weeklyXp = prefs.getInt('quest_weeklyXp') ?? 0;
      
      dailyPerfectLesson = prefs.getInt('quest_dailyPerfectLesson') ?? 0;
      dailyLines = prefs.getInt('quest_dailyLines') ?? 0;
      dailyMins = prefs.getInt('quest_dailyMins') ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Column(
          children: [
            // 1. HEADER (Profil Tiana)
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.transparent,
                    backgroundImage: AssetImage('assets/images/tiana.jpg'),
                  ),
                  const SizedBox(width: 12),
                  const Text("Tiana", style: TextStyle(color: AppColors.textWhite, fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            // 2. CONTENU DES QUÊTES (Scrollable)
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // --- WEEKLY QUESTS ---
                    const Text("Quests of the Week", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 24),
                    
                    _buildQuestBar("Learns for 20 minutes", weeklyMins, 20, isRightAligned: false),
                    _buildQuestBar("Ends one section", weeklySections, 1, isRightAligned: true),
                    _buildQuestBar("Earns 70 XP", weeklyXp, 70, isRightAligned: false),

                    const SizedBox(height: 30),

                    // --- DAILY QUESTS ---
                    const Text("Daily Quests", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 24),
                    
                    _buildQuestBar("Complete one perfect lesson", dailyPerfectLesson, 1, isRightAligned: false),
                    _buildQuestBar("Draws three perfect lines", dailyLines, 3, isRightAligned: true),
                    _buildQuestBar("Learns for 5 minutes", dailyMins, 5, isRightAligned: false),
                    
                    const SizedBox(height: 40), // Espace avant la navbar
                  ],
                ),
              ),
            ),

            // 3. BARRE DE NAVIGATION (Index 1 = Baguette magique)
            const CustomBottomNav(currentIndex: 1),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // 🌟 NOUVEAU : LE COMPOSANT BARRE DE PROGRESSION INTELLIGENT
  // ==========================================
  Widget _buildQuestBar(String title, int current, int max, {required bool isRightAligned}) {
    // 🌟 CORRECTION 1 : On bloque le chiffre affiché pour qu'il ne dépasse pas le max (ex: 3/3 au lieu de 18/3)
    int displayCurrent = current > max ? max : current; 
    
    double progress = (displayCurrent / max).clamp(0.0, 1.0);
    bool isZero = progress == 0.0;
    
    Color emptyRed = const Color(0xFF8E2E2E);
    Color knobPurple = const Color(0xFF2E1744); 
    
    double barWidth = 240.0;
    double barHeight = 32.0;

    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: isRightAligned ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          
          Container(
            width: barWidth,
            height: barHeight,
            decoration: BoxDecoration(
              color: isZero ? emptyRed : Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Stack(
              children: [
                if (!isZero)
                  Container(
                    width: barWidth * progress,
                    decoration: BoxDecoration(
                      color: AppColors.accentYellow,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                
                Center(
                  child: Text(
                    // 🌟 CORRECTION 1 (suite) : On affiche la variable bloquée
                    "$displayCurrent/$max", 
                    style: TextStyle(
                      color: isZero ? Colors.white70 : AppColors.backgroundPurple, 
                      fontWeight: FontWeight.bold
                    )
                  ),
                ),
                
                Positioned(
                  left: isZero ? 4 : (barWidth * progress) - 28,
                  top: 4,
                  child: Container(
                    width: barHeight - 8,
                    height: barHeight - 8,
                    decoration: BoxDecoration(
                      color: knobPurple,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}