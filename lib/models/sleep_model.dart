class SleepModel {
  final DateTime date;
  final double heuresDormies;
  final bool bienDormis;

  SleepModel({
    required this.date,
    required this.heuresDormies,
    required this.bienDormis,
  });

  // Convertir en Map pour le stockage
  Map<String, dynamic> toMap() {
    return {
      'date': date.toIso8601String(),
      'heuresDormies': heuresDormies,
      'bienDormis': bienDormis,
    };
  }

  // Créer depuis une Map (lecture stockage)
  factory SleepModel.fromMap(Map<String, dynamic> map) {
    return SleepModel(
      date: DateTime.parse(map['date']),
      heuresDormies: map['heuresDormies'],
      bienDormis: map['bienDormis'],
    );
  }

  @override
  String toString() {
    return 'SleepModel(date: $date, heures: $heuresDormies, bienDormis: $bienDormis)';
  }
}