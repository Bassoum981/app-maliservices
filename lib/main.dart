import 'package:flutter/material.dart';
import 'login_screen.dart'; // Importe ton fichier
import 'welcome_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MaliServices',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
      home: const WelcomeScreen(), // Affiche la page de connexion au lancement
    );
  }
}
