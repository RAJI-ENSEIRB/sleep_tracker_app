import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/sleep_controller.dart';
import '../controllers/user_controller.dart';
import '../constants.dart';
import 'input_view.dart';
import 'auth_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final sleepController = Provider.of<SleepController>(context);
    final userController = Provider.of<UserController>(context);
    
    // 🔍 DEBUG : Afficher dans la console
    print("════════════════════════════════");
    print("DEBUG HomeView :");
    print("hasProfile: ${userController.hasProfile}");
    print("userProfile: ${userController.userProfile}");
    print("prénom: ${userController.userProfile?.prenom}");
    print("nom: ${userController.userProfile?.nom}");
    print("════════════════════════════════");
    
    // Récupérer le prénom de l'utilisateur
    final String prenom = userController.userProfile?.prenom ?? "Utilisateur";
    
    return Scaffold(
      appBar: AppBar(
        title: const Text(appName),
        centerTitle: true,
        backgroundColor: primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            // 🔧 BOUTON DE DEBUG (TEMPORAIRE - à supprimer plus tard)
            Container(
              color: Colors.red[50],
              padding: const EdgeInsets.all(8),
              margin: const EdgeInsets.only(bottom: 20),
              child: Column(
                children: [
                  const Text(
                    "🔧 MODE DEBUG",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () async {
                      print("🗑️ Suppression du profil...");
                      
                      final userCtrl = Provider.of<UserController>(
                        context,
                        listen: false,
                      );
                      
                      await userCtrl.deleteProfile();
                      
                      print("✅ Profil supprimé");
                      print("🔄 Redirection vers AuthView...");
                      
                      // Redirection vers la page d'inscription
                      if (context.mounted) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AuthView(),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(
                      "🗑️ Supprimer profil et recommencer",
                    ),
                  ),
                ],
              ),
            ),
            
            // Icône
            const Icon(
              Icons.bedtime,
              size: 80,
              color: primaryColor,
            ),
            
            const SizedBox(height: 20),
            
            // Message personnalisé avec le prénom
            Text(
              "Bonjour $prenom ! 👋",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 10),
            
            // Message de bienvenue
            const Text(
              welcomeText,
              style: TextStyle(
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 40),
            
            // Afficher la dernière nuit si existe
            if (sleepController.lastSleep != null) ...[
              Card(
                elevation: 4,
                color: accentColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        "Dernière nuit :",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "${sleepController.lastSleep!.heuresDormies} heures",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            sleepController.lastSleep!.bienDormis
                                ? Icons.check_circle
                                : Icons.cancel,
                            color: sleepController.lastSleep!.bienDormis
                                ? Colors.green
                                : Colors.red,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            sleepController.lastSleep!.bienDormis
                                ? "Bien dormi"
                                : "Mal dormi",
                            style: TextStyle(
                              fontSize: 16,
                              color: sleepController.lastSleep!.bienDormis
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
            
            // Bouton principal : Enregistrer ma nuit
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const InputView(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3,
              ),
              child: const Text(
                "Enregistrer ma nuit",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Nombre total de nuits enregistrées
            Text(
              "${sleepController.sleepRecords.length} nuits enregistrées",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Informations de profil (pour debug)
            if (userController.userProfile != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    const Text(
                      "📋 Informations du profil :",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Nom complet : ${userController.userProfile!.nomComplet}",
                      style: const TextStyle(fontSize: 11),
                    ),
                    Text(
                      "Âge : ${userController.userProfile!.age} ans",
                      style: const TextStyle(fontSize: 11),
                    ),
                    Text(
                      "Poids : ${userController.userProfile!.poids} kg",
                      style: const TextStyle(fontSize: 11),
                    ),
                    Text(
                      "Taille : ${userController.userProfile!.taille} cm",
                      style: const TextStyle(fontSize: 11),
                    ),
                    Text(
                      "IMC : ${userController.userProfile!.imc.toStringAsFixed(1)} (${userController.userProfile!.categorieImc})",
                      style: const TextStyle(fontSize: 11),
                    ),
                  ],
                ),
              ),
            
          ],
        ),
      ),
    );
  }
}