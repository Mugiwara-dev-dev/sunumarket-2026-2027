import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../../main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();// Appel de la fonction initState pour initialiser l'état du widget
    Timer(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const MyHomePage(title: 'Sunumarket'),// Navigue vers la page d'accueil après 2 secondes
          ),// Fin du MaterialPageRoute
      ); // navigue dans la page d'accueil après 2 secondes
    });// Fin du Timer
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset('assets/images/logo.png',width: 200),
        ), // Affiche le logo de l'application au centre de l'écran
      );// Fin du Scaffold
  }
}