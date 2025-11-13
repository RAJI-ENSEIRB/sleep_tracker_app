import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile_model.dart';

/// Service de gestion du profil utilisateur
class UserService {
  
  // Singleton
  UserService._internal();
  static final UserService _instance = UserService._internal();
  factory UserService() => _instance;
  
  // Clés pour SharedPreferences
  static const String _keyHasProfile = 'has_profile';
  static const String _keyUserProfile = 'user_profile';
  
  /// Vérifier si un profil existe
  Future<bool> hasProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final result = prefs.getBool(_keyHasProfile) ?? false;
    print("🔍 [UserService] hasProfile: $result");
    return result;
  }
  
  /// Sauvegarder le profil utilisateur
  Future<void> saveProfile(UserProfileModel profile) async {
    print("💾 [UserService] Sauvegarde du profil: ${profile.prenom} ${profile.nom}");
    
    final prefs = await SharedPreferences.getInstance();
    
    final String profileJson = jsonEncode(profile.toMap());
    print("💾 [UserService] JSON: $profileJson");
    
    await prefs.setString(_keyUserProfile, profileJson);
    await prefs.setBool(_keyHasProfile, true);
    
    print("✅ [UserService] Profil sauvegardé");
  }
  
  /// Récupérer le profil utilisateur
  Future<UserProfileModel?> getProfile() async {
    print("📖 [UserService] getProfile() appelé");
    
    final prefs = await SharedPreferences.getInstance();
    
    final bool exists = prefs.getBool(_keyHasProfile) ?? false;
    print("📖 [UserService] exists: $exists");
    
    if (!exists) {
      print("📖 [UserService] Pas de profil");
      return null;
    }
    
    final String? profileJson = prefs.getString(_keyUserProfile);
    print("📖 [UserService] JSON récupéré: $profileJson");
    
    if (profileJson == null) {
      print("📖 [UserService] JSON null");
      return null;
    }
    
    final Map<String, dynamic> map = jsonDecode(profileJson);
    final profile = UserProfileModel.fromMap(map);
    print("📖 [UserService] Profil décodé: ${profile.prenom} ${profile.nom}");
    
    return profile;
  }
  
  /// Mettre à jour le profil
  Future<void> updateProfile(UserProfileModel profile) async {
    print("🔄 [UserService] Mise à jour du profil");
    await saveProfile(profile);
  }
  
  /// Supprimer le profil
  Future<void> deleteProfile() async {
    print("🗑️ [UserService] Suppression du profil");
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserProfile);
    await prefs.setBool(_keyHasProfile, false);
    
    print("✅ [UserService] Profil supprimé");
  }
}