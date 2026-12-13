//Partie 2 : Null safety
//Exercice 2.1 : Description facultative
/*void main() {
  String? description;
  description = 'Sac à dos pour ordinateur portable';
  print("Longueur : ${description?.length}");

  print("Description : ${description ?? "Aucune description"}");
}*/

// Exercice 2.2 : Note client
/*void main() {
  double? note;
  note = 4.5;
  print("Note : ${note/5 ?? "pas encore notée"}");
}*/

// Exercice 2.3 : l'operateur !
void main() {
  String? description;
  //description = 'Sac à dos pour ordinateur portable';
  print("Longueur : ${description!.length}");// Erreur : on ne peut pas utiliser l'operateur ! sur une variable null; on doit d'abord verifier si la variable est null avant de l'utiliser
}