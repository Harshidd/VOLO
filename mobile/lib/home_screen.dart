import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'design_system.dart';
import 'main.dart';
import 'onboarding_flow.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final targetLang = ref.watch(selectedLangProvider);
    final uiLang = ref.watch(uiLangProvider);

    final Map<String, dynamic> translations = {
      "tr": {
        "hub": "KONUŞMA MERKEZİ",
        "scenarios": "HAYAT SENARYOLARI",
        "vocabulary": "KELİME İSTASYONLARI",
        "numbers": "SAYILAR VE PARA",
        "intro": "Speak Faster, Not Study Longer.",
        "tagline": "Günde 5 dk, 300 kelimeyle hayatta kal.",
        "dailyTitle": "BUGÜNÜN 5 CÜMLESİ",
        "dailyAction": "5 DK'LIK PRATİĞE BAŞLA"
      },
      "en": {
        "hub": "SPEAKING HUB",
        "scenarios": "LIFE SCENARIOS",
        "vocabulary": "VOCABULARY HUB",
        "numbers": "NUMBERS & MONEY",
        "intro": "Speak Faster, Not Study Longer.",
        "tagline": "5 mins a day, 300 words for survival.",
        "dailyTitle": "TODAY'S 5 PHRASES",
        "dailyAction": "START 5-MIN DRILL"
      }
    };

    final t = translations[uiLang] ?? translations["en"];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const WelcomeScreen())),
                      icon: const Icon(Icons.logout_rounded, color: Colors.grey, size: 28),
                    ),
                    Row(
                      children: [
                         _statBadge(Icons.local_fire_department_rounded, "14", Colors.orange),
                         const SizedBox(width: 12),
                         _statBadge(Icons.star_rounded, "520", Colors.blue),
                      ],
                    ),
                  ],
                ),
                
                const SizedBox(height: 32),
                Text(t["hub"], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1.5)),
                Text(t["intro"], style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: VoloTheme.textDark, letterSpacing: -1, fontStyle: FontStyle.italic)),
                Text(t["tagline"], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 0.5)),

                const SizedBox(height: 32),
                
                // Today's 5 Phrases Banner
                _dailyBanner(context, ref, t),

                const SizedBox(height: 24),
                const Text("MISSION TOOLS", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 1.5, color: Colors.grey)),
                const SizedBox(height: 16),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _smallTile(
                        context,
                        title: t["scenarios"],
                        color: const Color(0xFF1CB0F6),
                        shadowColor: const Color(0xFF1899D6),
                        icon: Icons.forum_rounded,
                        onTap: () => Navigator.pushNamed(context, '/catalog'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _smallTile(
                        context,
                        title: t["vocabulary"],
                        color: const Color(0xFFFF9600),
                        shadowColor: const Color(0xFFE68700),
                        icon: Icons.auto_awesome_rounded,
                        onTap: () => Navigator.pushNamed(context, '/words'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                
                // Numbers Specialty
                _mainActionTile(
                  context,
                  title: t["numbers"],
                  subtitle: "PRICES & COUNTING EXPERT",
                  color: const Color(0xFFFFC800),
                  shadowColor: const Color(0xFFCCA000),
                  icon: Icons.tag_rounded,
                  onTap: () {
                    ref.read(activeScenarioProvider.notifier).state = 'numbers';
                    Navigator.pushNamed(context, '/practice_intro');
                  },
                ),

                const SizedBox(height: 40),
                
                const Text("QUICK START", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 1.5, color: Colors.grey)),
                const SizedBox(height: 16),
                _buildQuickGrid(context, ref),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statBadge(IconData icon, String val, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: color.withOpacity(0.2), width: 2),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 4),
          Text(val, style: TextStyle(fontWeight: FontWeight.w900, color: color, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _dailyBanner(BuildContext context, WidgetRef ref, dynamic t) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF58CC02),
        borderRadius: BorderRadius.circular(32),
        border: const Border(bottom: BorderSide(color: Color(0xFF46A302), width: 8)),
      ),
      padding: const EdgeInsets.all(24),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -40,
            bottom: -40,
            child: Opacity(
              opacity: 0.2,
              child: Transform.rotate(
                angle: -0.2,
                child: const Icon(Icons.rocket_launch_rounded, size: 140, color: Colors.white),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.auto_awesome_rounded, color: Colors.amberAccent, size: 16),
                  const SizedBox(width: 4),
                  Text(t["dailyTitle"], style: TextStyle(color: Colors.white.withOpacity(0.8), fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 1.5)),
                ],
              ),
              const SizedBox(height: 8),
              const Text("\"I would like to order a coffee.\"", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22, fontStyle: FontStyle.italic, height: 1.1)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.read(activeScenarioProvider.notifier).state = 'restaurant';
                  Navigator.pushNamed(context, '/practice_intro');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF58CC02),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text(t["dailyAction"], style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 0.5)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _smallTile(BuildContext context, {required String title, required Color color, required Color shadowColor, required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 140,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(28),
          border: Border(bottom: BorderSide(color: shadowColor, width: 6)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              title, 
              textAlign: TextAlign.center, 
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 13, height: 1.1, letterSpacing: -0.2),
              maxLines: 2,
              overflow: TextOverflow.visible,
            ),
          ],
        ),
      ),
    );
  }

  Widget _mainActionTile(BuildContext context, {required String title, required String subtitle, required Color color, required Color shadowColor, required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(32),
          border: Border(bottom: BorderSide(color: shadowColor, width: 8)),
        ),
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
              child: Icon(icon, color: Colors.white, size: 32),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22, height: 1.1)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.7), fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 1)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white54, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickGrid(BuildContext context, WidgetRef ref) {
    final scenarios = [
      {'id': 'market', 'icon': Icons.shopping_basket_rounded, 'color': Colors.emerald, 'label': 'MARKET'},
      {'id': 'taxi', 'icon': Icons.local_taxi_rounded, 'color': Colors.blue, 'label': 'TAXI'},
      {'id': 'doctor', 'icon': Icons.health_and_safety_rounded, 'color': Colors.rose, 'label': 'HEALTH'},
      {'id': 'restaurant', 'icon': Icons.restaurant_menu_rounded, 'color': Colors.orange, 'label': 'FOOD'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.3,
      ),
      itemCount: scenarios.length,
      itemBuilder: (context, index) {
        final sc = scenarios[index];
        return GestureDetector(
          onTap: () {
            ref.read(activeScenarioProvider.notifier).state = sc['id'] as String;
            Navigator.pushNamed(context, '/practice_intro');
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.grey.withOpacity(0.1), width: 2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(sc['icon'] as IconData, color: sc['color'] as Color, size: 32),
                const SizedBox(height: 8),
                Text(sc['label'] as String, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 1)),
              ],
            ),
          ),
        );
      },
    );
  }
}
