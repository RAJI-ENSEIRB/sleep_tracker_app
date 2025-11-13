import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/sleep_model.dart';
import '../constants.dart';

/// Service de stockage local
/// Responsable de sauvegarder/lire les données dans SharedPreferences
class StorageService {
  
  // Singleton pattern : une seule instance pour toute l'app
  StorageService._internal();
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  
  
  /// Sauvegarder une nuit de sommeil
  Future<void> saveSleepEntry(SleepModel sleep) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Récupère les données existantes
    final List<String> existingData = 
        prefs.getStringList(storageKeySleepEntries) ?? [];
    
    // Convertit le modèle en JSON
    final String newEntry = jsonEncode(sleep.toMap());
    
    // Ajoute la nouvelle entrée
    existingData.add(newEntry);
    
    // Sauvegarde
    await prefs.setStringList(storageKeySleepEntries, existingData);
  }
  
  /// Récupérer toutes les nuits enregistrées
  Future<List<SleepModel>> getAllSleepEntries() async {
    final prefs = await SharedPreferences.getInstance();
    
    final List<String> storedData = 
        prefs.getStringList(storageKeySleepEntries) ?? [];
    
    // Convertit chaque JSON en SleepModel
    return storedData
        .map((item) => SleepModel.fromMap(jsonDecode(item)))
        .toList();
  }
  
  /// Supprimer toutes les données
  Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(storageKeySleepEntries);
  }
  
  /// Récupérer la dernière nuit enregistrée
  Future<SleepModel?> getLastSleepEntry() async {
    final allEntries = await getAllSleepEntries();
    if (allEntries.isEmpty) return null;
    return allEntries.last;
  }
}