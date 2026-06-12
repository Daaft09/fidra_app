import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/widgets/custom_bottom_nav.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  int tianaXp = 0;
  List<Map<String, dynamic>> leaderboardData = [];

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }

  Future<void> _loadLeaderboard() async {
    final prefs = await SharedPreferences.getInstance();
    // 🌟 On lit les vrais points d'XP gagnés par l'utilisateur !
    int currentXp = prefs.getInt('quest_weeklyXp') ?? 0;

    // Liste des faux joueurs de la ligue
    List<Map<String, dynamic>> players = [
      {"name": "Chris", "xp": 447, "avatar": "assets/images/chris.jpg", "isMe": false}, // Remplace par tes images d'avatars si tu en as
      {"name": "Knight07", "xp": 421, "avatar": "assets/images/knight.jpg", "isMe": false},
      {"name": "Lara", "xp": 398, "avatar": "assets/images/lara.jpg", "isMe": false},
      {"name": "Slothyyy", "xp": 325, "avatar": "assets/images/sloth.jpg", "isMe": false},
      {"name": "Kay", "xp": 294, "avatar": "assets/images/kay.jpg", "isMe": false},
    ];

    // 🌟 On ajoute dynamiquement l'utilisateur (Tiana) avec ses vrais points !
    players.add({
      "name": "Tiana (You)",
      "xp": currentXp,
      "avatar": "assets/images/tiana.jpg",
      "isMe": true
    });

    // On trie la liste du plus grand nombre d'XP au plus petit
    players.sort((a, b) => b['xp'].compareTo(a['xp']));

    setState(() {
      tianaXp = currentXp;
      leaderboardData = players;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Stack(
          children: [
            // 1. 🌟 LA COLONNE LATÉRALE TEAL BLUE (Design d'origine respecté !)
            Positioned(
              left: 0, top: 0, bottom: 60,
              child: Container(
                width: 65,
                color: AppColors.tealBlue,
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    // Petite goutte décorative du haut
                    const Icon(Icons.water_drop, color: AppColors.backgroundPurple, size: 24),
                  ],
                ),
              ),
            ),

            // 2. LE CONTENU DU CLASSEMENT
            Padding(
              padding: const EdgeInsets.only(bottom: 60.0), // Pour laisser la place à la navbar
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- HEADER DE LA LIGUE ---
                  const Padding(
                    padding: EdgeInsets.only(left: 90.0, top: 30.0, bottom: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Watercolor League",
                          style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Top 3 advance to the next league",
                          style: TextStyle(color: Colors.white60, fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),

                  // --- LISTE DES JOUEURS COMPACTE ET FLUIDE ---
                  Expanded(
                    child: ListView.builder(
                      itemCount: leaderboardData.length,
                      padding: const EdgeInsets.only(top: 10),
                      itemBuilder: (context, index) {
                        final player = leaderboardData[index];
                        bool isMe = player['isMe'];

                        return Container(
                          height: 70, // Taille fixe et compacte pour éviter l'effet "trop gros"
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              // Zone de positionnement à cheval sur la ligne Teal
                              SizedBox(
                                width: 95,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    // Chiffre du rang (1, 2, 3...)
                                    Text(
                                      "${index + 1}",
                                      style: TextStyle(
                                        color: isMe ? AppColors.accentYellow : Colors.white70,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    // Avatar au rayon parfait de 23
                                    CircleAvatar(
                                      radius: 23,
                                      backgroundColor: isMe ? AppColors.accentYellow : Colors.transparent,
                                      child: CircleAvatar(
                                        radius: 21,
                                        backgroundImage: AssetImage(player['avatar']),
                                      ),
                                    ),
                                    const SizedBox(width: 5), // Déborde pile sur la frontière
                                  ],
                                ),
                              ),

                              // Infos du joueur (Nom + Ligue)
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            player['name'],
                                            style: TextStyle(
                                              color: isMe ? AppColors.accentYellow : Colors.white,
                                              fontSize: 16,
                                              fontWeight: isMe ? FontWeight.w900 : FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            "${player['xp']} XP",
                                            style: const TextStyle(color: Colors.white54, fontSize: 13),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        "Watercolor League",
                                        style: TextStyle(
                                          color: isMe ? AppColors.accentYellow.withOpacity(0.8) : const Color(0xFF6B8EFF),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // 3. LA BARRE DE NAVIGATION (Index 2 = Couronne du classement)
            const Positioned(
              left: 0, right: 0, bottom: 0,
              child: CustomBottomNav(currentIndex: 2),
            ),
          ],
        ),
      ),
    );
  }
}