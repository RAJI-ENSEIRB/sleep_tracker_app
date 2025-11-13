import 'package:flutter/material.dart';

// Nom et infos globales de l'application
const String appName = "Sleep Tracker";
const String welcomeText = "Bienvenue sur ton suivi de sommeil !";
const String dailyQuestion = "Combien d'heures as-tu dormi ?";

// Heure à laquelle la notification quotidienne sera envoyée
const int notificationHour = 8; 
const int notificationMinute = 0;

// Palette de couleurs principales
const Color primaryColor = Color(0xFF4C7DF0); 
const Color accentColor = Color(0xFFB3C7FF);
const Color backgroundColor = Color(0xFFF5F6FA);

// Messages d'état du sommeil
const String goodSleepMessage = "Tu as bien dormi 😴";
const String badSleepMessage = "Essaie de dormir un peu plus ⏰";

// Clés utilisées pour le stockage local (SharedPreferences)
const String storageKeySleepEntries = "sleep_entries";

