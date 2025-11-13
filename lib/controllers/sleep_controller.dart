import 'package:flutter/material.dart';
import '../models/sleep_model.dart';
import '../services/sleep_service.dart';

/// Contrôleur pour gérer l'état du sommeil
/// Ne fait QUE stocker les données (pas d'analyse)
class SleepController extends ChangeNotifier {
  
  final SleepService _sleepService = SleepService();
  
  // État
  List<SleepModel> _sleepRecords = [];
  List<SleepModel> get sleepRecords => _sleepRecords;
  
  SleepModel? _lastSleep;
  SleepModel? get lastSleep => _lastSleep;
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  
  String? _errorMessage;
  String? get errorMessage => _errorMessage;
  
  /// Enregistrer une nouvelle nuit
  Future<void> saveSleep({
    required double heures,
    required bool bienDormi,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    
    try {
      await _sleepService.saveSleep(
        heures: heures,
        bienDormi: bienDormi,
      );
      
      await loadAllSleepRecords();
      
      _isLoading = false;
      notifyListeners();
      
    } catch (e) {
      _isLoading = false;
      _errorMessage = "Erreur : $e";
      notifyListeners();
    }
  }
  
  /// Charger toutes les nuits
  Future<void> loadAllSleepRecords() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _sleepRecords = await _sleepService.getAllSleepRecords();
      _lastSleep = await _sleepService.getLastSleepRecord();
      
      _isLoading = false;
      notifyListeners();
      
    } catch (e) {
      _isLoading = false;
      _errorMessage = "Erreur : $e";
      notifyListeners();
    }
  }
  
  /// Effacer toutes les données
  Future<void> clearAllData() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      await _sleepService.clearAllData();
      _sleepRecords = [];
      _lastSleep = null;
      
      _isLoading = false;
      notifyListeners();
      
    } catch (e) {
      _isLoading = false;
      _errorMessage = "Erreur : $e";
      notifyListeners();
    }
  }
}