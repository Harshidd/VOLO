import 'package:flutter/material.dart';

class VoloTheme {
  // Brand Colors from Tailwind UI
  static const primary = Color(0xFF8B5CF6);    // violet-500
  static const background = Color(0xFFF8F9FA); // Gray-50ish
  static const surface = Colors.white;
  static const textDark = Color(0xFF111827);   // gray-900
  static const textLight = Color(0xFF6B7280);  // gray-500
  static const accentEmerald = Color(0xFF34D399); // emerald-400
  static const accentAmber = Color(0xFFFBBF24);   // amber-400
  
  static const tertiary = Color(0xFFE5E7EB);

  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> subtleShadow = softShadow;

  static ThemeData get meditative => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        fontFamily: 'Inter',
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          background: background,
          surface: surface,
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: textDark, letterSpacing: -1.0),
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: textDark),
          bodyLarge: TextStyle(fontSize: 17, color: textDark, height: 1.5),
          bodyMedium: TextStyle(fontSize: 15, color: textLight, height: 1.6),
        ),
      );
}

// Category Model
class CategoryModel {
  final String id;
  final String title;
  final IconData icon;
  final Color color;
  final String description;

  CategoryModel({required this.id, required this.title, required this.icon, required this.color, required this.description});
}

final List<CategoryModel> voloCategories = [
  CategoryModel(id: 'daily', title: 'Günlük Hayat', icon: Icons.chat_bubble_outline_rounded, color: Colors.blue, description: 'Sokakta duyacağın ilk cümleler.'),
  CategoryModel(id: 'market', title: 'Market & Alışveriş', icon: Icons.shopping_bag_outlined, color: Colors.orange, description: 'Kasa, tartı ve pazar jargonları.'),
  CategoryModel(id: 'office', title: 'Resmi İşler', icon: Icons.description_outlined, color: Colors.indigo, description: 'Belediye ve ofis yazışmaları.'),
  CategoryModel(id: 'hospital', title: 'Sağlık & Hastane', icon: Icons.medical_services_outlined, color: Colors.red, description: 'Doktor görüşmeleri ve eczane.'),
  CategoryModel(id: 'travel', title: 'Ulaşım & Seyahat', icon: Icons.directions_bus_outlined, color: Colors.green, description: 'Tren, otobüs ve yön sorma.'),
];

// Data Model for Survival Scenarios
class SurvivalStep {
  final String text;
  final String translation;
  final String speaker; // 'User' or 'Bot'

  SurvivalStep({required this.text, required this.translation, required this.speaker});
}

class SurvivalScenario {
  final String id;
  final String title;
  final String category;
  final IconData icon;
  final List<SurvivalStep> steps;

  SurvivalScenario({required this.id, required this.title, required this.category, required this.icon, required this.steps});
}

final List<SurvivalScenario> globalScenarios = [
  SurvivalScenario(
    id: 'market_bag',
    title: 'Poşet İsteme',
    category: 'Market',
    icon: Icons.shopping_cart_outlined,
    steps: [
      SurvivalStep(text: "Mag ik een tasje, alstublieft?", translation: "Bir poşet alabilir miyim, lütfen?", speaker: 'User'),
      SurvivalStep(text: "Natuurlijk, dat is dertig cent.", translation: "Tabii, otuz cent.", speaker: 'Bot'),
      SurvivalStep(text: "Alstublieft, dank u wel.", translation: "Buyurun, teşekkür ederim.", speaker: 'User'),
    ],
  ),
  SurvivalScenario(
    id: 'belediye_row',
    title: 'Sıra Numarası Sorma',
    category: 'Resmi İşler',
    icon: Icons.confirmation_number_outlined,
    steps: [
      SurvivalStep(text: "Waar ka ik een nummertje trekken?", translation: "Nereden numara alabilirim?", speaker: 'User'),
      SurvivalStep(text: "Daar bij de automaat, meneer.", translation: "Şuradaki otomatın yanında, beyefendi.", speaker: 'Bot'),
      SurvivalStep(text: "Dank u, ik zie het.", translation: "Teşekkürler, görüyorum.", speaker: 'User'),
    ],
  ),
];
