import 'package:flutter/material.dart';
import 'design_system.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingContent> _pages = [
    OnboardingContent(
      title: "Sokakta Hayatta Kal",
      subtitle: "Gramerle vakit kaybetme. Belçika sokaklarında ihtiyacın olan ilk 300 kelimeyi meditatif bir ritüelle öğren.",
      image: Icons.auto_awesome_mosaic_rounded,
    ),
    OnboardingContent(
      title: "Sana Özel Bağlam",
      subtitle: "Yazılımcı mısın? Turist misin? VOLO örnekleri senin hayatına ve personana göre otomatik uyarlar.",
      image: Icons.psychology_outlined,
    ),
    OnboardingContent(
      title: "Her Gün 5 Dakika",
      subtitle: "Bağımlılık yapmayan, sakin ve kararlı bir öğrenme süreci. Sadece 5 dakikalık bir günlük ritüel.",
      image: Icons.spa_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoloTheme.background,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (idx) => setState(() => _currentPage = idx),
            itemCount: _pages.length,
            itemBuilder: (context, index) => _buildPage(_pages[index]),
          ),
          _buildNavigation(),
        ],
      ),
    );
  }

  Widget _buildPage(OnboardingContent content) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(content.image, size: 100, color: VoloTheme.primary),
          const SizedBox(height: 60),
          Text(
            content.title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: VoloTheme.primary, letterSpacing: -1),
          ),
          const SizedBox(height: 24),
          Text(
            content.subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 17, color: Color(0xFF6B7280), height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigation() {
    return Positioned(
      bottom: 60,
      left: 40,
      right: 40,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_pages.length, (idx) => _buildDot(idx)),
          ),
          const SizedBox(height: 48),
          ElevatedButton(
            onPressed: () {
              if (_currentPage < _pages.length - 1) {
                _pageController.nextPage(duration: const Duration(milliseconds: 600), curve: Curves.easeInOutCubic);
              } else {
                // TODO: Save first run flag
                Navigator.pushReplacementNamed(context, '/home');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: VoloTheme.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 64),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 0,
            ),
            child: Text(
              _currentPage == _pages.length - 1 ? "BAŞLAYALIM" : "DEVAM ET",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(right: 8),
      height: 8,
      width: _currentPage == index ? 24 : 8,
      decoration: BoxDecoration(
        color: _currentPage == index ? VoloTheme.primary : VoloTheme.tertiary,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class OnboardingContent {
  final String title;
  final String subtitle;
  final IconData image;

  OnboardingContent({required this.title, required this.subtitle, required this.image});
}
