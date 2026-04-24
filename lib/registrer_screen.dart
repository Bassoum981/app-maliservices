import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  static const Color maliServicesGreen = Color(0xFF08BB7A);
  int _currentStep = 0; // Pour gérer les étapes 1, 2 et 3

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            // 1. Logo en haut
            Image.asset('assets/logo.png', height: 120),

            const SizedBox(height: 20),

            // 2. Titres
            const Text(
              "Creer un compte Pro",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: maliServicesGreen,
              ),
            ),
            const Text(
              "Rejoignez MaliServices Pro",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 30),

            // 3. Indicateur d'étapes (Custom Stepper)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStepCircle("1", "Profil", isActive: _currentStep >= 0),
                _buildStepLine(isActive: _currentStep >= 1),
                _buildStepCircle("2", "Metier", isActive: _currentStep >= 1),
                _buildStepLine(isActive: _currentStep >= 2),
                _buildStepCircle("3", "Securite", isActive: _currentStep >= 2),
              ],
            ),

            const SizedBox(height: 40),

            // 4. Formulaire (Etape 1 : Profil)
            if (_currentStep == 0) ...[
              Row(
                children: [
                  Expanded(
                    child: _buildLabelledField("Prenom", "Votre prénom"),
                  ),
                  const SizedBox(width: 15),
                  Expanded(child: _buildLabelledField("Nom", "Votre nom")),
                ],
              ),
              const SizedBox(height: 20),
              _buildLabelledField("Email", "exemple@mail.com"),
              const SizedBox(height: 20),
              _buildLabelledField("Numero de telephone", "+223 ..."),
              const SizedBox(height: 20),
              _buildLabelledField(
                "Creer un mot de passe",
                "********",
                isPassword: true,
              ),
              const SizedBox(height: 20),
              _buildLabelledField(
                "Confirmer le mot de passe",
                "********",
                isPassword: true,
              ),

              const SizedBox(height: 20),
              // Case à cocher "Se rappeler de moi"
              Row(
                children: [
                  Checkbox(
                    value: false,
                    onChanged: (v) {},
                    activeColor: maliServicesGreen,
                  ),
                  const Text(
                    "SE RAPPELER DE MOI",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 40),

            // 5. Bouton CONTINUER
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  if (_currentStep < 2) {
                    setState(() => _currentStep++);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: maliServicesGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "CONTINUER",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget pour les cercles d'étapes (1, 2, 3)
  Widget _buildStepCircle(
    String number,
    String label, {
    bool isActive = false,
  }) {
    return Column(
      children: [
        CircleAvatar(
          radius: 15,
          backgroundColor: isActive ? maliServicesGreen : Colors.grey[300],
          child: Text(
            number,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  // Widget pour la ligne entre les étapes
  Widget _buildStepLine({bool isActive = false}) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(bottom: 20),
        color: isActive ? maliServicesGreen : Colors.grey[300],
      ),
    );
  }

  // Widget pour les champs avec Label au-dessus (comme sur ton image)
  Widget _buildLabelledField(
    String label,
    String hint, {
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            obscureText: isPassword,
            decoration: InputDecoration(
              hintText: hint,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 15,
              ),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }
}
