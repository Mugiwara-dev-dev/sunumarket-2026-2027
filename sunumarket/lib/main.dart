import 'package:material_ui/material_ui.dart';// Importation du package material_ui pour utiliser les composants de l'interface utilisateur Material Design
import 'screens/splash/splash_screen.dart';
void main() {
  runApp(const MyApp());// Fonction principale qui lance l'application en exécutant le widget MyApp
}

class MyApp extends StatelessWidget {// Définition de la classe MyApp qui étend StatelessWidget, ce qui signifie que ce widget ne peut pas changer d'état après sa création
  const MyApp({super.key});
  // ce widget est la racine de votre application.
  @override//cette annotation indique que la méthode build est une méthode de remplacement de la classe parente StatelessWidget
  Widget build(BuildContext context) {
    return MaterialApp(// Utilisation du widget MaterialApp pour configurer l'application
      title: 'SunuMarket',// Définit le titre de l'application
      theme: ThemeData(// definit le thème de l'application en utilisant une couleur de base
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 255, 111, 154)),
      ),
      home: const SplashScreen(),// Définit l'écran de démarrage comme écran d'accueil de l'application
    );
  }
}

class MyHomePage extends StatefulWidget {// Définition de la classe MyHomePage qui étend StatefulWidget, ce qui signifie que ce widget peut changer d'état après sa création
  const MyHomePage({super.key, required this.title});// Constructeur de la classe MyHomePage qui prend un paramètre title obligatoire

  final String title;// Déclaration d'une variable finale title qui stocke le titre de la page d'accueil

  @override// cette annotation indique que la méthode createState est une méthode de remplacement de la classe parente StatefulWidget
  State<MyHomePage> createState() => _MyHomePageState();//
}

class _MyHomePageState extends State<MyHomePage> {// Définition de la classe _MyHomePageState qui étend State<MyHomePage>, ce qui signifie que cette classe gère l'état de la page d'accueil
  int _counter = 0;

  void _incrementCounter() {
    setState(()// Appel de la fonction setState pour notifier le framework que l'état du widget a changé 
    {
      _counter++;
    });// Incrémente la valeur de _counter de 1 à chaque fois que l'utilisateur appuie sur le bouton
  }

  @override// cette annotation indique que la méthode build est une méthode de remplacement de la classe parente State<MyHomePage>
  Widget build(BuildContext context) {
    return Scaffold(// Utilisation du widget Scaffold pour créer la structure de base de l'interface utilisateur
      appBar: AppBar(// Utilisation du widget AppBar pour créer une barre d'application en haut de l'écran
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,// Définit la couleur de fond de la barre d'application en utilisant la couleur inverse primaire du thème actuel
        title: Text(widget.title),// Affiche le titre de la page d'accueil dans la barre d'application en utilisant la variable title passée en paramètre au widget MyHomePage
      ),
      body: Center(// Utilisation du widget Center pour centrer le contenu de la page d'accueil
        child: Column(// Utilisation du widget Column pour afficher les widgets enfants en colonne
          mainAxisAlignment: .center,// Définit l'alignement principal de la colonne pour centrer les widgets enfants verticalement
          children: [
            const Text('vous avez appuyé sur le bouton ce nombre de fois:'),
            Text(
              '$_counter',// Affiche la valeur actuelle de _counter dans un widget Text
              style: Theme.of(context).textTheme.headlineMedium,// Définit le style du texte en utilisant le thème actuel de l'application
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
