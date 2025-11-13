import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/user_controller.dart';
import '../constants.dart';
import 'home_view.dart';

/// Écran de création du profil utilisateur
/// Affiché uniquement au premier lancement
class ProfileSetupView extends StatefulWidget {
  const ProfileSetupView({super.key});

  @override
  State<ProfileSetupView> createState() => _ProfileSetupViewState();
}

class _ProfileSetupViewState extends State<ProfileSetupView> {
  
  // Contrôleurs pour les champs de texte
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _poidsController = TextEditingController();
  final TextEditingController _tailleController = TextEditingController();
  
  // Message de validation
  String? _validationMessage;
  
  @override
  void dispose() {
    _nomController.dispose();
    _ageController.dispose();
    _poidsController.dispose();
    _tailleController.dispose();
    super.dispose();
  }
  
  /// Valider et créer le profil
  Future<void> _handleCreateProfile() async {
    // Validation du nom
    if (_nomController.text.trim().isEmpty) {
      setState(() {
        _validationMessage = "⚠️ Entre ton nom";
      });
      return;
    }
    
    // Validation de l'âge
    final int? age = int.tryParse(_ageController.text);
    if (age == null || age < 1 || age > 150) {
      setState(() {
        _validationMessage = "⚠️ Entre un âge valide";
      });
      return;
    }
    
    // Validation du poids
    final double? poids = double.tryParse(_poidsController.text);
    if (poids == null || poids < 20 || poids > 300) {
      setState(() {
        _validationMessage = "⚠️ Entre un poids valide (20-300 kg)";
      });
      return;
    }
    
    // Validation de la taille
    final double? taille = double.tryParse(_tailleController.text);
    if (taille == null || taille < 50 || taille > 250) {
      setState(() {
        _validationMessage = "⚠️ Entre une taille valide (50-250 cm)";
      });
      return;
    }
    
    // Tout est OK, créer le profil
    final controller = Provider.of<UserController>(context, listen: false);
    
    await controller.createProfile(
      nom: _nomController.text.trim(),
      age: age,
      poids: poids,
      taille: taille,
    );
    
    // Navigation vers la page d'accueil
    if (mounted && controller.hasProfile) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeView()),
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<UserController>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Créer mon profil"),
        backgroundColor: primaryColor,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            
            const SizedBox(height: 20),
            
            // Message d'introduction
            const Text(
              "Bienvenue ! 👋",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 10),
            
            const Text(
              "Pour personnaliser ton expérience, "
              "parle-nous un peu de toi :",
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 40),
            
            // Champ Nom
            TextField(
              controller: _nomController,
              decoration: InputDecoration(
                labelText: "Ton nom",
                hintText: "Ex: Jean",
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Champ Âge
            TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Ton âge",
                hintText: "Ex: 25",
                prefixIcon: const Icon(Icons.cake),
                suffixText: "ans",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Champ Poids
            TextField(
              controller: _poidsController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Ton poids",
                hintText: "Ex: 70",
                prefixIcon: const Icon(Icons.monitor_weight),
                suffixText: "kg",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Champ Taille
            TextField(
              controller: _tailleController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Ta taille",
                hintText: "Ex: 175",
                prefixIcon: const Icon(Icons.height),
                suffixText: "cm",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Message de validation
            if (_validationMessage != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  _validationMessage!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            
            // Bouton de création
            ElevatedButton(
              onPressed: controller.isLoading ? null : _handleCreateProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: controller.isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      "Créer mon profil",
                      style: TextStyle(fontSize: 18),
                    ),
            ),
            
            const SizedBox(height: 20),
            
            // Note de confidentialité
            const Text(
              "🔒 Tes données restent sur ton téléphone",
              style: TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            
          ],
        ),
      ),
    );
  }
}