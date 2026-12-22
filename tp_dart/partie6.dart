// Partie 6 : Mini-projet, le panier SunuMarket en console


// Le catalogue : une liste de produits, chaque produit est une Map (clé -> valeur)
final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

// Parité fixe : 1 € = 655.957 FCFA
const double tauxFcfa = 655.957;

//  FONCTIONS DES PARTIES PRÉCÉDENTES réutilisées

// Livraison gratuite à partir de 50 €, sinon 5 €
double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0 : 5;

// Montant de la réduction selon le code promo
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
      return 0; // pas de réduction
  }
}

// FONCTIONS DU MINI-PROJET

// 2) Cherche un produit dans le catalogue grâce à son id.
// Le "?" après Map signifie : la fonction peut retourner null (produit absent).
Map<String, dynamic>? trouverProduit(int id) {
  for (final produit in catalogue) {
    if (produit['id'] == id) {
      return produit; // trouvé : on le retourne
    }
  }
  return null; // parcouru tout le catalogue sans le trouver
}

// 3) Ajoute un produit au panier.
// panier : Map<id du produit, quantité>
// {int quantite = 1} : paramètre nommé facultatif, vaut 1 par défaut
void ajouterAuPanier(Map<int, int> panier, int idProduit, {int quantite = 1}) {
  // On vérifie d'abord que le produit existe dans le catalogue
  if (trouverProduit(idProduit) == null) {
    print('Produit introuvable'); // id inconnu : on s'arrête
    return;
  }
  // panier[idProduit] vaut null si le produit n'est pas encore dans le panier.
  // "?? 0" : dans ce cas on part de 0. Puis on ajoute la quantité.
  panier[idProduit] = (panier[idProduit] ?? 0) + quantite;
}

// 4) Retire UN exemplaire d'un produit du panier.
void retirerDuPanier(Map<int, int> panier, int idProduit) {
  final quantite = panier[idProduit]; // int? : null si absent du panier
  if (quantite == null) {
    return; // rien à retirer
  }
  if (quantite <= 1) {
    panier.remove(idProduit); // il n'en restait qu'un : on supprime la ligne
  } else {
    panier[idProduit] = quantite - 1; // sinon on diminue de 1
  }
}

// 5) Somme des (prix x quantité) de chaque ligne du panier.
double sousTotal(Map<int, int> panier) {
  double total = 0;
  // panier.entries : parcourt chaque paire (id, quantité)
  for (final ligne in panier.entries) {
    final produit = trouverProduit(ligne.key); // ligne.key = id
    if (produit != null) {
      // ligne.value = quantité
      total += (produit['price'] as double) * ligne.value;
    }
  }
  return total;
}

// 6) Affiche le reçu complet.
// [String? codePromo] : paramètre positionnel facultatif (peut être null)
void afficherRecu(Map<int, int> panier, [String? codePromo]) {
  print('==== Reçu SunuMarket ====');

  // Une ligne par produit : titre, quantité, prix de la ligne
  for (final ligne in panier.entries) {
    final produit = trouverProduit(ligne.key)!; // "!" : on est sûr qu'il existe
    final prixLigne = (produit['price'] as double) * ligne.value;
    print('${produit['title']} x${ligne.value} : ${prixLigne.toStringAsFixed(2)} €');
  }

  final st = sousTotal(panier);
  print('Sous-total : ${st.toStringAsFixed(2)} €');

  // Réduction : 0 s'il n'y a pas de code promo
  double reduction = 0;
  if (codePromo != null) {
    reduction = reductionPromo(codePromo, st);
    print('Réduction ($codePromo) : -${reduction.toStringAsFixed(2)} €');
  }

  // Les frais de livraison se calculent sur le montant APRÈS réduction
  final apresReduction = st - reduction;
  final frais = fraisLivraison(apresReduction);
  print('Livraison : ${frais == 0 ? 'offerte' : '${frais.toStringAsFixed(2)} €'}');

  // Total final en euros puis en FCFA (arrondi à l'unité)
  final total = apresReduction + frais;
  final totalFcfa = (total * tauxFcfa).round();
  print('Total : ${total.toStringAsFixed(2)} € soit $totalFcfa FCFA');
  print('=========================');
}

// Le SCENARIO 

void main() {
  // 1) Le panier : une Map vide (id du produit -> quantité)
  final Map<int, int> panier = {};

  ajouterAuPanier(panier, 1); // le sac (id 1), quantité 1
  ajouterAuPanier(panier, 2, quantite: 3);  // 3 t-shirts (id 2)
  ajouterAuPanier(panier, 5, quantite: 2);  // 2 disques durs (id 5)
  ajouterAuPanier(panier, 5); // un 3e disque dur

  retirerDuPanier(panier, 5); // on retire un disque dur (il en reste 2)

  ajouterAuPanier(panier, 42); // id inexistant : "Produit introuvable", sans planter

  afficherRecu(panier, 'TABASKI'); // reçu avec le code promo
}