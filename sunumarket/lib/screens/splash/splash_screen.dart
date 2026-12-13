import 'dart:async';// Importation de la bibliothèque dart:async pour utiliser la classe Timer
import 'package:material_ui/material_ui.dart';
import '../../main.dart';// Importation du fichier main.dart pour accéder à la classe MyHomePage

class SplashScreen extends StatefulWidget {// Définition de la classe SplashScreen qui étend StatefulWidget, ce qui signifie que ce widget peut changer d'état après sa création
  const SplashScreen({super.key});// Constructeur de la classe SplashScreen qui prend un paramètre key optionnel

  @override
  State<SplashScreen> createState() => _SplashScreenState();// Définition de la méthode createState qui crée l'état du widget SplashScreen en retournant une instance de _SplashScreenState
}

class _SplashScreenState extends State<SplashScreen> {// Définition de la classe _SplashScreenState qui étend State<SplashScreen>, ce qui signifie que cette classe gère l'état du widget SplashScreen
  @override
  void initState() {// Définition de la méthode initState qui est appelée lorsque l'état du widget est initialisé
    super.initState();// Appel de la fonction initState pour initialiser l'état du widget

    Timer(const Duration(seconds: 2), () {// Création d'un Timer qui attend 2 secondes avant d'exécuter la fonction de rappel
      Navigator.of(context).pushReplacement(// Utilisation de la fonction pushReplacement pour remplacer l'écran actuel par un nouvel écran
        MaterialPageRoute(// Création d'une route de navigation vers la page d'accueil
          builder: (context) => const MyHomePage(title: 'Sunumarket'),//
          ),// Fin du MaterialPageRoute
      ); // navigue dans la page d'accueil après 2 secondes
    });// Fin du Timer
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(// Utilisation du widget Scaffold pour créer la structure de base de l'interface utilisateur
      body: Center(// affichage du logo de l'application au centre de l'écran
        child: Image.asset('assets/images/logo.png',width: 200),
        ),
      );// Fin du Scaffold
  }
}