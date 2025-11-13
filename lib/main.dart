import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/sleep_controller.dart';
import 'controllers/user_controller.dart';
import 'views/home_view.dart';
import 'views/auth_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => SleepController()..loadAllSleepRecords(),
        ),
        ChangeNotifierProvider(
          create: (context) => UserController()..checkProfile(),
        ),
      ],
      child: MaterialApp(
        title: 'Sleep Tracker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        home: const AppStartup(),
      ),
    );
  }
}

/// Widget qui décide quelle page afficher au démarrage
class AppStartup extends StatelessWidget {
  const AppStartup({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = Provider.of<UserController>(context);
    
    // Pendant le chargement
    if (userController.isLoading) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.bedtime,
                size: 80,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 20),
              const CircularProgressIndicator(),
              const SizedBox(height: 20),
              const Text(
                "Chargement...",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      );
    }
    
    // Si profil existe → Page d'accueil
    if (userController.hasProfile) {
      return const HomeView();
    }
    
    // Sinon → Page d'authentification
    return const AuthView();
  }
}