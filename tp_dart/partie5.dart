// Partie 5 : Structures de contrôle

final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

// Exercice 5.1 : Badge de prix (if / else if / else)
String badgePrix(double prix) {
  if (prix < 20) {
    return 'Petit prix';
  } else if (prix < 100) {
    return 'Prix moyen';
  } else {
    return 'Premium';
  }
}

// Exercice 5.2 : Frais de livraison (opérateur ternaire, en une seule ligne)
double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0 : 5;

// Exercice 5.4 : Codes promo (switch / case)
double reductionPromo(String code, double sousTotal) {
  switch (code) {
    case 'BIENVENUE':
      return sousTotal * 0.10; // 10 % du sous-total
    case 'TABASKI':
      return sousTotal * 0.20; // 20 % du sous-total
    case 'SUNU5':
      return 5; // 5 € fixes
    default:
      print('Code promo invalide');
      return 0;
  }
}

void main() {
  // --- Exercice 5.1 : badge de chaque produit ---
  print('--- 5.1 Badges ---');
  for (final p in catalogue) {
    print('${p['title']} : ${badgePrix(p['price'])}');
  }

  // --- Exercice 5.2 : test des frais de livraison ---
  print('--- 5.2 Livraison ---');
  print('Panier 30 € : ${fraisLivraison(30)} €');   // 5.0
  print('Panier 120 € : ${fraisLivraison(120)} €'); // 0.0

  // --- Exercice 5.3 : les boucles ---
  print('--- 5.3 Boucles ---');

  // for classique, numéroté à partir de 1 grâce à l'index
  for (int i = 0; i < catalogue.length; i++) {
    print('${i + 1}. ${catalogue[i]['title']}');
  }

  // for-in : compter les produits avec une note >= 4
  int nbBonneNote = 0;
  for (final p in catalogue) {
    if (p['rating'] >= 4) {
      nbBonneNote++;
    }
  }
  print('Produits notés 4 ou plus : $nbBonneNote'); // 3

  // while : stock de 5, chaque client achète 2
  int stock = 5;
  while (stock >= 2) {
    stock -= 2;
    print('Achat effectué, stock restant : $stock');
  }
  print('Rupture de stock'); // il reste 1, on ne peut plus en acheter 2

  // --- Exercice 5.4 : codes promo ---
  print('--- 5.4 Codes promo ---');
  print(reductionPromo('BIENVENUE', 100)); // 10.0
  print(reductionPromo('TABASKI', 100));   // 20.0
  print(reductionPromo('SUNU5', 100));     // 5.0
  print(reductionPromo('XYZ', 100));       // Code promo invalide, puis 0.0
}