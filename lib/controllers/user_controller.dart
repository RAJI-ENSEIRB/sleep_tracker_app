import 'package:flutter/material.dart';
import '../models/user_profile_model.dart';
import '../services/user_service.dart';

/// Contrôleur pour gérer l'état du profil utilisateur
class UserController extends ChangeNotifier {
  
  final UserService _userService = UserService();
  
  // État
  UserProfileModel? _userProfile;
  UserProfileModel? get userProfile => _userProfile;
  
  bool _hasProfile = false;
  bool get hasProfile => _hasProfile;
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  
  String? _errorMessage;
  String? get errorMessage => _errorMessage;
  
  /// Vérifier au démarrage si un profil existe
  Future<void> checkProfile() async {
    print("🔍 [UserController] checkProfile() appelé");
    
    _isLoading = true;
    notifyListeners();
    
    try {
      _hasProfile = await _userService.hasProfile();
      print("🔍 [UserController] hasProfile: $_hasProfile");
      
      if (_hasProfile) {
        _userProfile = await _userService.getProfile();
        print("🔍 [UserController] Profil chargé: ${_userProfile?.prenom} ${_userProfile?.nom}");
      } else {
        print("🔍 [UserController] Aucun profil trouvé");
      }
      
      _isLoading = false;
      notifyListeners();
      
    } catch (e) {
      print("❌ [UserController] Erreur: $e");
      _isLoading = false;
      _errorMessage = "Erreur : $e";
      notifyListeners();
    }
  }
  
  /// Créer un nouveau profil (inscription)
  Future<void> createProfile({
    required String nom,
    required String prenom,
    required int age,
    required double poids,
    required double taille,
    String? email,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    
    try {
      final profile = UserProfileModel(
        nom: nom,
        prenom: prenom,
        age: age,
        poids: poids,
        taille: taille,
        email: email,
      );
      
      await _userService.saveProfile(profile);
      
      _userProfile = profile;
      _hasProfile = true;
      
      _isLoading = false;
      notifyListeners();
      
      print("✅ Compte créé : ${profile.nomComplet}");
      
    } catch (e) {
      _isLoading = false;
      _errorMessage = "Erreur : $e";
      notifyListeners();
    }
  }
  
  /// Mettre à jour le profil
  Future<void> updateProfile({
    required String nom,
    required String prenom,
    required int age,
    required double poids,
    required double taille,
    String? email,
  }) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final profile = UserProfileModel(
        nom: nom,
        prenom: prenom,
        age: age,
        poids: poids,
        taille: taille,
        email: email,
      );
      
      await _userService.updateProfile(profile);
      _userProfile = profile;
      
      _isLoading = false;
      notifyListeners();
      
    } catch (e) {
      _isLoading = false;
      _errorMessage = "Erreur : $e";
      notifyListeners();
    }
  }
  
  /// Supprimer le profil (déconnexion)
  Future<void> deleteProfile() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      await _userService.deleteProfile();
      _userProfile = null;
      _hasProfile = false;
      
      _isLoading = false;
      notifyListeners();
      
    } catch (e) {
      _isLoading = false;
      _errorMessage = "Erreur : $e";
      notifyListeners();
    }
  }
}