import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'design_system.dart';
import 'main.dart';

class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    final targetLang = ref.watch(selectedLangProvider);
    final uiLang = ref.watch(uiLangProvider);

    final Map<String, dynamic> langs = {
      "en": {"name": "English", "flag": "🇬🇧"},
      "de": {"name": "German", "flag": "🇩🇪"},
      "nl": {"name": "Dutch", "flag": "🇳🇱"},
    };

    final Map<String, dynamic> uiT = {
      "tr": {
        "title": "DİL SEÇİMİ",
        "uiSelect": "UYGULAMA DİLİ",
        "learnSelect": "HANGİ DİLİ ÖĞRENMEK İSTERSİN?",
        "start": "EĞİTİME BAŞLA"
      },
      "en": {
        "title": "LANGUAGE SELECTION",
        "uiSelect": "APP LANGUAGE",
        "learnSelect": "WHICH LANGUAGE DO YOU WANT TO LEARN?",
        "start": "START TRAINING"
      }
    };

    final t = uiT[uiLang] ?? uiT["en"];

    return Scaffold(
      backgroundColor: VoloTheme.primary,
      body: LayoutBuilder(builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  // App Language Toggle Top Right
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          _uiLangButton("TR", uiLang == "tr"),
                          const SizedBox(width: 8),
                          _uiLangButton("EN", uiLang == "en"),
                        ],
                      ),
                    ),
                  ),

                  // Hero
                  Expanded(
                    flex: 3,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white.withOpacity(0.2)),
                            ),
                            child: const Icon(Icons.auto_awesome_rounded, size: 60, color: Colors.white),
                          ),
                          const SizedBox(height: 20),
                          const Text("VOLO", style: TextStyle(fontSize: 56, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -2)),
                          const Text("Fast Survival Skills.", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white70)),
                        ],
                      ),
                    ),
                  ),

                  // Selection Sheet
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(56)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(t["learnSelect"], textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.black, color: Colors.grey, letterSpacing: 1.2)),
                        const SizedBox(height: 32),
                        
                        // Learning Lang Select
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.grey[50],
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: VoloTheme.primary.withOpacity(0.1)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: targetLang,
                              isExpanded: true,
                              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: VoloTheme.primary),
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: VoloTheme.textDark),
                              items: langs.keys.map((String key) {
                                return DropdownMenuItem<String>(
                                  value: key,
                                  child: Row(
                                    children: [
                                      Text(langs[key]["flag"], style: const TextStyle(fontSize: 24)),
                                      const SizedBox(width: 12),
                                      Text(langs[key]["name"]),
                                    ],
                                  ),
                                );
                              }).toList(),
                              onChanged: (val) => ref.read(selectedLangProvider.notifier).state = val!,
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 48),
                        
                        ElevatedButton(
                          onPressed: () => Navigator.pushNamed(context, '/home'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: VoloTheme.primary,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 64),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                            elevation: 8,
                            shadowColor: VoloTheme.primary.withOpacity(0.4),
                          ),
                          child: Text(t["start"], style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _uiLangButton(String label, bool active) {
    return GestureDetector(
      onTap: () => ref.read(uiLangProvider.notifier).state = label.toLowerCase(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(label, style: TextStyle(color: active ? VoloTheme.primary : Colors.white70, fontWeight: FontWeight.black, fontSize: 12)),
      ),
    );
  }
}
