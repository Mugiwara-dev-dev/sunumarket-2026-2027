//Partie 4 : Les fonctions
//Exercice 4.1 : Total d'une ligne de panier
/*void main() {
  double total = totalLigne(22.3, 3);
  print("le Total est : $total €");
}

double totalLigne(double prix, int quantite) {
  return prix * quantite;
}*/

//Exercice 4.2 : Fonction fléchée
/*void main() {
  print(convertirEnFcfa(109.95));

}
int convertirEnFcfa(double prixEuro) => (prixEuro * 655.957).round();
*/

//Exercice 4.3 : Paramètres nommés avec valeurs par défaut
/*void main() {
  print(formaterPrix(22.3)); // on ne donne que le montant, la devise et le nombre de décimales prendront les valeurs par défaut
  print(formaterPrix(14628, devise: "FCFA", decimales: 0));

}
String formaterPrix(double montant, {String devise = "€", int decimales = 2}) { // les accolades {} indiquent que les paramètres sont nommés et optionnels; on peut donc les passer dans n'importe quel ordre et ne pas les passer du tout
  return "${montant.toStringAsFixed(decimales)} $devise";// String formaterPrix(...) : la fonction retourne un texte;montant.toStringAsFixed(decimales) : transforme le nombre en texte avec le nombre de décimales demandé;'${...} $devise' : interpolation. On colle le nombre, un espace, puis la devise
}*/

//Exercice 4.4 : le mot clé required
/*void main() {
  print(appliquerRemise(prix: 64.0).toStringAsFixed(2));// toStringAsFixed(2) : transforme le nombre en texte avec 2 décimales
  print(appliquerRemise(prix: 55.99, pourcentage: 20).toStringAsFixed(2));
}

 double appliquerRemise({required double prix, double pourcentage = 10}) { // les accolades {} indiquent que les paramètres sont nommés et optionnels; on peut donc les passer dans n'importe quel ordre et ne pas les passer du tout
  return prix - (prix * pourcentage / 100);
  }
  //si nous appelons appliquerRemise() sans argument, nous aurons une erreur car le paramètre prix est requis, marqué "required".
*/

//Exercice 4.5 : Paramètres positionnels optionnels
/*void main() {
  print(messageBienvenue("Awa"));
  print(messageBienvenue("Awa", "Thies"));
}

String messageBienvenue(String prenom, [String? ville]){
  if (ville != null) {
    return "Bienvenue sur SunuMarket, $prenom de $ville !";
  } else {
    return "Bienvenue sur SunuMarket, $prenom !";
  }
}
*/

// Exercice 4.6 : Fonctions anonymes et fonctions en argument

final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

// Fonction de filtre : le critère est reçu en argument (c'est une fonction).
List<Map<String, dynamic>> filtrer(
  List<Map<String, dynamic>> produits,
  bool Function(Map<String, dynamic>) critere,
) {
  final resultat = <Map<String, dynamic>>[];
  for (final p in produits) {
    if (critere(p)) {
      resultat.add(p);
    }
  }
  return resultat;
}

void main() {
  // 1) where : produits à moins de 100 €
  final moinsDe100 = catalogue.where((p) => p['price'] < 100);
  for (final p in moinsDe100) {
    print(p['title']);
  }
  print('Nombre : ${moinsDe100.length}'); // 3

  // 2) map : titres en majuscules
  final titresMajuscules =
      catalogue.map((p) => (p['title'] as String).toUpperCase()).toList();
  print(titresMajuscules);

  // 3) fold : valeur totale, puis prix moyen
  final total = catalogue.fold<double>(0, (somme, p) => somme + p['price']);
  final moyenne = total / catalogue.length;
  print('Total : ${total.toStringAsFixed(2)} €');     // 1056.24
  print('Moyenne : ${moyenne.toStringAsFixed(2)} €'); // 176.04

  // 4) filtrer avec un critère passé en argument
  final electronics = filtrer(catalogue, (p) => p['category'] == 'electronics');
  print(electronics.map((p) => p['title']).toList());

  final bien = filtrer(catalogue, (p) => p['rating'] >= 4);
  print(bien.map((p) => p['title']).toList());
}