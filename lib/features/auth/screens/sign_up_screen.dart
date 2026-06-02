import 'package:flutter/material.dart';
import 'package:fidra_app/core/constants/colors.dart';
import 'package:fidra_app/features/exercise/models/screens/home_screen.dart';

import 'sign_in_screen.dart'; // Lien vers la page de connexion

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- BOUTON SKIP ---
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    // Si on skip, on va vers l'accueil (sans sauvegarder la progression plus tard)
                    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const HomeScreen()));
                  },
                  child: const Text("Skip", style: TextStyle(color: Colors.white54, fontSize: 16)),
                ),
              ),
              
              const SizedBox(height: 10),

              // --- TITRE FIDRA ---
              const Center(
                child: Text(
                  "FIDRA",
                  style: TextStyle(color: AppColors.textWhite, fontSize: 54, fontWeight: FontWeight.w900, letterSpacing: 2.0),
                ),
              ),
              
              const SizedBox(height: 40),

              // --- CHAMPS DE SAISIE ---
              _buildInputLabel("Email"),
              _buildTextField(false),

              _buildInputLabel("Password"),
              _buildTextField(true),

              _buildInputLabel("Username(optional)"),
              _buildTextField(false),

              const SizedBox(height: 10),

              // --- BOUTON CRÉER COMPTE ---
              SizedBox(
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentYellow,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: () {
                    // Plus tard : Logique de création de compte
                  },
                  child: const Text(
                    "Create my account",
                    style: TextStyle(color: AppColors.backgroundPurple, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // --- SÉPARATEUR "OU" ---
              Row(
                children: [
                  const Expanded(child: Divider(color: Colors.white38, thickness: 1)),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Text("OU", style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold)),
                  ),
                  const Expanded(child: Divider(color: Colors.white38, thickness: 1)),
                ],
              ),

              const SizedBox(height: 30),

              // --- BOUTONS RÉSEAUX SOCIAUX ---
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.tealBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                        icon: const Icon(Icons.g_mobiledata, color: Colors.white, size: 36), // Icône Google par défaut
                        label: const Text("Google", style: TextStyle(color: AppColors.textWhite, fontSize: 16, fontWeight: FontWeight.bold)),
                        onPressed: () {},
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.tealBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                        icon: const Icon(Icons.facebook, color: Colors.white, size: 28),
                        label: const Text("Facebook", style: TextStyle(color: AppColors.textWhite, fontSize: 16, fontWeight: FontWeight.bold)),
                        onPressed: () {},
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // --- TEXTES LÉGAUX ---
              const Center(
                child: Text("(Les textes administratifs)", style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold)),
              ),

              const SizedBox(height: 40),

              // --- LIEN VERS CONNEXION ---
              Center(
                child: GestureDetector(
                  onTap: () {
                    // Va vers la page de connexion
                    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const SignInScreen()));
                  },
                  child: RichText(
                    text: const TextSpan(
                      text: "I already have ",
                      style: TextStyle(color: AppColors.textWhite, fontSize: 16, fontWeight: FontWeight.bold),
                      children: [
                        TextSpan(
                          text: "an account",
                          style: TextStyle(color: AppColors.accentYellow, decoration: TextDecoration.underline),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGETS FACTORY ---
  Widget _buildInputLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
      child: Text(text, style: const TextStyle(color: AppColors.textWhite, fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildTextField(bool isPassword) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: TextField(
        obscureText: isPassword && !_isPasswordVisible,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey[350],
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
          suffixIcon: isPassword 
            ? IconButton(
                icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off, color: Colors.black54),
                onPressed: () {
                  setState(() { _isPasswordVisible = !_isPasswordVisible; });
                },
              )
            : null,
        ),
      ),
    );
  }
}