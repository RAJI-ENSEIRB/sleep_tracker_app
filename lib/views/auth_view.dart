import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/user_controller.dart';
import '../constants.dart';
import 'home_view.dart';

/// Page d'authentification / Inscription
/// Affichée au premier lancement pour créer le profil
class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  
  // Contrôleurs pour les champs de texte
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _poidsController = TextEditingController();
  final TextEditingController _tailleController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  
  // Message de validation
  String? _validationMessage;
  
  // Clé du formulaire pour validation
  final _formKey = GlobalKey<FormState>();
  
  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _ageController.dispose();
    _poidsController.dispose();
    _tailleController.dispose();
    _emailController.dispose();
    super.dispose();
  }
  
  /// Valider et créer le compte
  Future<void> _handleCreateAccount() async {
    
    // Reset message de validation
    setState(() {
      _validationMessage = null;
    });
    
    // Validation du prénom
    if (_prenomController.text.trim().isEmpty) {
      setState(() {
        _validationMessage = "⚠️ Entre ton prénom";
      });
      return;
    }
    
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
        _validationMessage = "⚠️ Entre un âge valide (1-150)";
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
    
    // Email optionnel (pas de validation stricte)
    final String? email = _emailController.text.trim().isEmpty 
        ? null 
        : _emailController.text.trim();
    
    // Tout est OK, créer le compte
    final controller = Provider.of<UserController>(context, listen: false);
    
    await controller.createProfile(
      nom: _nomController.text.trim(),
      prenom: _prenomController.text.trim(),
      age: age,
      poids: poids,
      taille: taille,
      email: email,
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
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                
                const SizedBox(height: 40),
                
                // Logo / Icône
                Icon(
                  Icons.bedtime_outlined,
                  size: 80,
                  color: primaryColor,
                ),
                
                const SizedBox(height: 20),
                
                // Titre
                const Text(
                  "Bienvenue ! 👋",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 10),
                
                // Sous-titre
                Text(
                  "Créons ton profil de sommeil",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 40),
                
                // Champ Prénom
                _buildTextField(
                  controller: _prenomController,
                  label: "Prénom *",
                  hint: "Ex: Jean",
                  icon: Icons.person_outline,
                ),
                
                const SizedBox(height: 16),
                
                // Champ Nom
                _buildTextField(
                  controller: _nomController,
                  label: "Nom *",
                  hint: "Ex: Dupont",
                  icon: Icons.badge_outlined,
                ),
                
                const SizedBox(height: 16),
                
                // Champ Âge
                _buildTextField(
                  controller: _ageController,
                  label: "Âge *",
                  hint: "Ex: 25",
                  icon: Icons.cake_outlined,
                  keyboardType: TextInputType.number,
                  suffix: "ans",
                ),
                
                const SizedBox(height: 16),
                
                // Champ Poids
                _buildTextField(
                  controller: _poidsController,
                  label: "Poids *",
                  hint: "Ex: 70",
                  icon: Icons.monitor_weight_outlined,
                  keyboardType: TextInputType.number,
                  suffix: "kg",
                ),
                
                const SizedBox(height: 16),
                
                // Champ Taille
                _buildTextField(
                  controller: _tailleController,
                  label: "Taille *",
                  hint: "Ex: 175",
                  icon: Icons.height_outlined,
                  keyboardType: TextInputType.number,
                  suffix: "cm",
                ),
                
                const SizedBox(height: 16),
                
                // Champ Email (optionnel)
                _buildTextField(
                  controller: _emailController,
                  label: "Email (optionnel)",
                  hint: "Ex: jean.dupont@email.com",
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                ),
                
                const SizedBox(height: 10),
                
                // Note champs obligatoires
                Text(
                  "* Champs obligatoires",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontStyle: FontStyle.italic,
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // Message de validation
                if (_validationMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red[300]!),
                      ),
                      child: Text(
                        _validationMessage!,
                        style: TextStyle(
                          color: Colors.red[700],
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                
                // Bouton de création
                ElevatedButton(
                  onPressed: controller.isLoading ? null : _handleCreateAccount,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  child: controller.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          "Créer mon compte",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
                
                const SizedBox(height: 30),
                
                // Note de confidentialité
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.lock_outline,
                        color: primaryColor,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "Tes données restent sur ton téléphone et ne sont jamais partagées",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 20),
                
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  /// Widget helper pour créer un champ de texte stylisé
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    String? suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType ?? TextInputType.text,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[400]),
            prefixIcon: Icon(icon, color: primaryColor),
            suffixText: suffix,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: primaryColor, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }
}