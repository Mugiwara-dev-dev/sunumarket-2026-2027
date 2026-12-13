//Partie 3 : Les lists et les map
//Exercice 3.1 : Les catégories
/*void main() {
  List<String> categories = ["electronics", "jewelery", "men's clothing", "women's clothing"];
  print("Catégories : ${categories.length} ; ${categories.first} et ${categories.last}");
  categories.add("alimentation");
  if (categories.contains("jewelery" )) {
    print("La catégorie jewelery est présente dans la liste");
  }else {
    print("La catégorie jewelery n'est pas présente dans la liste");
  }
  categories.remove("women's clothing");
  print(categories);
}*/

// Exercice 3.2 : un produits sous forme de map
/*void main() {
  Map<String, dynamic> produit = {
    "titre": "Fjallraven Backpack",
    "prix": 109.95,
  };
  print("Titre : ${produit["titre"]} ; Prix : ${produit["prix"]}");
  produit["prix"] = 99.95;
  produit.addAll( {"stock": 12});
  if (produit.containsKey(produit["description"])) {
    print("La description est présente dans la map");
  } else {
    print("La description n'est pas présente dans la map");
  }

  for (var key in produit.keys){ // on met .keys pour recuperer les clés de la map et on peut ensuite utiliser ces clés pour recuperer les valeurs correspondantes
    print("$key : ${produit[key]}");
  }
}*/

// Exercice 3.3 : Afficher le catalogue
void main() {
  final List<Map<String, dynamic>> catalogue = [ //dynamic permet de stocker n'importe quel type de valeur dans la map; Map <String, dynamic> permet de stocker des clés de type String et des valeurs de type dynamic
 {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category':
"men's clothing", 'rating': 3.9},
 {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category':
"men's clothing", 'rating': 4.1},
 {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category':
"men's clothing", 'rating': 4.7},
 {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category':
'jewelery', 'rating': 4.6},
 {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
 {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

final nouveautes = [
    {
      'id': 7,
      'title': 'Rain Jacket Women',
      'price': 39.99,
      'category': "women's clothing",
      'rating': 3.8,
    },
    {
      'id': 8,
      'title': 'Silver Ring',
      'price': 10.99,
      'category': 'jewelery',
      'rating': 3.0,
    },
  ];

  final catalogueComplet = [
    ...nouveautes, ...catalogue // on utilise l'operateur spread ... pour ajouter les elements de la liste nouveautes et de la liste catalogue dans la liste catalogueComplet
  ];
  for (var produit in catalogueComplet) {// on parcourt la liste catalogueComplet et on affiche les informations de chaque produit
    print("${produit["id"]}. ${produit["title"]} : ${produit["price"].toStringAsFixed(2)} € ");
  }
  print("la longueur est : ${catalogueComplet.length}");
}

// Exercice 3.4 : L'opérateur spread (...)
/*void main() {
  final nouveautes = [
    {
      'id': 7,
      'title': 'Rain Jacket Women',
      'price': 39.99,
      'category': "women's clothing",
      'rating': 3.8,
    },
    {
      'id': 8,
      'title': 'Silver Ring',
      'price': 10.99,
      'category': 'jewelery',
      'rating': 3.0,
    },
  ];

  final catalogueComplet = <Map<String, dynamic>>[
    ...nouveautes,
  ];

  for (var produit in catalogueComplet) {
    print("${produit['id']}. ${produit['title']} : ${produit['price'].toStringAsFixed(2)} €");
  }
}*/