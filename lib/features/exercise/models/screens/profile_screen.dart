import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // 🌟 NOUVEAU : Pour lire la mémoire
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/widgets/custom_bottom_nav.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // --- VARIABLES POUR STOCKER LES VRAIES STATISTIQUES ---
  int longestStreak = 0;
  int currentLevel = 1;

  @override
  void initState() {
    super.initState();
    _loadStats(); // 🌟 On calcule les stats à l'ouverture de l'écran
  }

  Future<void> _loadStats() async {
    final prefs = await SharedPreferences.getInstance();
    
    // 1. On récupère le niveau actuel (1 par défaut)
    int level = prefs.getInt('unlockedLevel') ?? 1;

    // 2. On récupère toutes les dates où tu as joué
    List<String> activeDays = prefs.getStringList('activeDays') ?? [];
    
    int calcLongestStreak = 0;

    // 3. LE MOTEUR DE CALCUL DE STREAK (La magie opère ici)
    if (activeDays.isNotEmpty) {
      // On transforme les textes ("2026-06-09") en vraies dates et on les trie
      List<DateTime> dates = activeDays.map((d) => DateTime.parse(d)).toList();
      dates.sort();

      calcLongestStreak = 1;
      int currentRun = 1;

      for (int i = 1; i < dates.length; i++) {
        // On regarde l'écart en jours entre deux dates enregistrées
        int diff = dates[i].difference(dates[i - 1]).inDays;
        
        if (diff == 1) {
          // Si c'est le lendemain exact, on augmente la série !
          currentRun++;
          if (currentRun > calcLongestStreak) calcLongestStreak = currentRun;
        } else if (diff > 1) {
          // Si on a raté plus d'un jour, la série retombe à 1
          currentRun = 1; 
        }
      }
    }

    // 4. On met à jour l'écran avec les vrais chiffres !
    setState(() {
      longestStreak = calcLongestStreak;
      currentLevel = level;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            const Text(
              "My book",
              style: TextStyle(color: AppColors.textWhite, fontSize: 36, fontWeight: FontWeight.bold),
            ),
            
            const SizedBox(height: 30),

            Column(
              children: [
                const CircleAvatar(
                  radius: 40, 
                  backgroundColor: Colors.transparent,
                  backgroundImage: AssetImage('assets/images/tiana.jpg'), 
                ),
                const SizedBox(height: 12),
                const Text(
                  "Tiana",
                  style: TextStyle(color: AppColors.textWhite, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 40),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.9,
                  children: [
                    // 🌟 CARTE 1 : LONGEST STREAK (Maintenant 100% Dynamique !)
                    _buildStatCard(
                      title: "Your longest streak",
                      content: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/encrier.png', width: 28, height: 28),
                          const SizedBox(width: 8),
                          // 👈 On affiche la variable longestStreak !
                          Text("$longestStreak days", style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),

                    // 🌟 CARTE 2 : CURRENT CHAPTER
                    _buildStatCard(
                      title: "Your current chapter",
                      content: Center(
                        // 👈 Petit bonus logique : on change le nom du chapitre selon ton niveau !
                        child: Text(currentLevel <= 6 ? "The Basics" : "Perspective", style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ),

                    // CARTE 3 : CURRENT RANK (Reste statique pour l'instant)
                    _buildStatCard(
                      title: "Your current rank",
                      content: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/master.png', width: 28, height: 28),
                          const SizedBox(width: 8),
                          const Text("Master", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),

                    // 🌟 CARTE 4 : CURRENT LEVEL (Maintenant Dynamique !)
                    _buildStatCard(
                      title: "Your current level",
                      content: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // 👈 On affiche ton vrai niveau !
                          Text("$currentLevel", style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Container(
                            width: 120,
                            height: 24,
                            decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12)),
                            child: Stack(
                              children: [
                                Container(
                                  // 👈 La barre de progression grandit selon ton niveau
                                  width: (currentLevel * 20.0).clamp(10.0, 120.0), 
                                  decoration: BoxDecoration(color: AppColors.accentYellow, borderRadius: BorderRadius.circular(12)),
                                ),
                                Center(
                                  child: Text(
                                    // 👈 On calcule les points (150 pts par niveau)
                                    "${currentLevel * 150} pts", 
                                    style: const TextStyle(color: AppColors.backgroundPurple, fontSize: 10, fontWeight: FontWeight.bold)
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const CustomBottomNav(currentIndex: -1),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({required String title, required Widget content}) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(color: AppColors.tealBlue, borderRadius: BorderRadius.circular(16)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly, 
        children: [
          Text(title, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.backgroundPurple, fontSize: 14, fontWeight: FontWeight.bold)),
          content,
        ],
      ),
    );
  }
}