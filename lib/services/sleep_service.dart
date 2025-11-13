import '../models/sleep_model.dart';
import 'storage_service.dart';

/// Service de gestion du sommeil
/// Contient toute la logique métier : analyse, verdict, statistiques
class SleepService {
  
  // Singleton
  SleepService._internal();
  static final SleepService _instance = SleepService._internal();
  factory SleepService() => _instance;
  
  
  // Instance du service de stockage
  final StorageService _storageService = StorageService();
  
  /// Enregistrer une nouvelle nuit de sommeil
  Future<void> saveSleep({
    required double heures,
    required bool bienDormi,
  }) async {
    
    final sleep = SleepModel(
      date: DateTime.now(),
      heuresDormies: heures,
      bienDormis: bienDormi,
    );
    
    await _storageService.saveSleepEntry(sleep);
  }
  
  /// Récupérer toutes les nuits
  Future<List<SleepModel>> getAllSleepRecords() async {
    return await _storageService.getAllSleepEntries();
  }
  
  /// Récupérer la dernière nuit
  Future<SleepModel?> getLastSleepRecord() async {
    return await _storageService.getLastSleepEntry();
  }
  
  

  
  /// Effacer toutes les données
  Future<void> clearAllData() async {
    await _storageService.clearAllData();
  }
}