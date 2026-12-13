import 'package:material_ui/material_ui.dart';
import 'screens/splash/splash_screen.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // ce widget est la racine de votre application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SunuMarket',
      theme: ThemeData(
        // definit le thème de l'application en utilisant une couleur de base
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const SplashScreen(),// Définit l'écran de démarrage comme écran d'accueil de l'application
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          // colonne principale de l'application
          mainAxisAlignment: .center,
          children: [
            const Text('vous avez appuyé sur le bouton ce nombre de fois:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],// Fin de la colonne
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',// Affiche un message d'info-bulle lorsque l'utilisateur survole le bouton
        child: const Icon(Icons.add),// Affiche une icône "+" sur le bouton
      ),
    );
  }
}
