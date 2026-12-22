
// Partie 1 : Variables, types et constantes
// Exercice 1.1 : Fiche produit

/*void main(){
  String titre = "Fjallraven Backpack";
  double prix = 109.95;
  int stock = 12;
  bool enPromo = true;

  print("$titre: $prix € ($stock en stock)");
}*/

//Exercice 1.2 : inference de type
/*void main() {
  var titre2 = "Fjallraven Backpack";
  var prix2 = 109.95;
  var stock2 = 12;
  var enPromo2 = true;

  print("$titre2: $prix2 € ($stock2 en stock)");
  // prix2 = "cher"; // Erreur de type : on ne peut pas assigner une chaîne de caractères à une variable de type double
}*/

//Exercice 1.3 : const ou final
/*void main(){
  const nomApp = "SunuMarket";// le nom est connu avant l'execution du programme et ne changera jamais
  const tauxFcfa = 655.957;// la parite 1 euro = 655.957 FCFA est fixe et connu avant l'execution du programme
  final dateCommande = DateTime.now();// la date de commande est connue seulement au moment de l'execution du programme et change a chaque lancement du programme
}*/

// Exercice 1.4 : prix en FCFA
/*void main(){ 
  var prix = 109.95;
  const tauxFcfa = 655.957;
  var prixFcfa = (prix * tauxFcfa).round();
  print("Prix : $prix € soit $prixFcfa FCFA");
 }*/

// Exercice 1.5 : etiquette multiligne
/*void main() {
  var nomApp = "SunuMarket";
  var titre = "Fjallraven Backpack";
  var prix = 109.95;
  var enPromo = true;

  var etiquette = '''
  ==== $nomApp ====
  $titre
  Prix : $prix €
  En promo : $enPromo
  ===================''';
  print(etiquette);
  
}*/
