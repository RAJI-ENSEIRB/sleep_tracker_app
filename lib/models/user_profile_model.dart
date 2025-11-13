/// Modèle représentant le profil de l'utilisateur
class UserProfileModel {
  final String nom;
  final String prenom;
  final int age;
  final double poids;    // en kg
  final double taille;   // en cm
  final String? email;   // Optionnel

  UserProfileModel({
    required this.nom,
    required this.prenom,
    required this.age,
    required this.poids,
    required this.taille,
    this.email,
  });

  /// Nom complet
  String get nomComplet => "$prenom $nom";

  /// Convertir en Map pour le stockage
  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'prenom': prenom,
      'age': age,
      'poids': poids,
      'taille': taille,
      'email': email,
    };
  }

  /// Créer depuis une Map
  factory UserProfileModel.fromMap(Map<String, dynamic> map) {
    return UserProfileModel(
      nom: map['nom'] as String,
      prenom: map['prenom'] as String,
      age: map['age'] as int,
      poids: (map['poids'] as num).toDouble(),
      taille: (map['taille'] as num).toDouble(),
      email: map['email'] as String?,
    );
  }

  /// Calculer l'IMC
  double get imc {
    final tailleEnMetres = taille / 100;
    return poids / (tailleEnMetres * tailleEnMetres);
  }

  /// Catégorie IMC
  String get categorieImc {
    if (imc < 18.5) return "Insuffisance pondérale";
    if (imc < 25) return "Corpulence normale";
    if (imc < 30) return "Surpoids";
    return "Obésité";
  }

  @override
  String toString() {
    return 'UserProfile(nom: $prenom $nom, age: $age, poids: $poids kg, taille: $taille cm)';
  }
}