import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'design_system.dart';

class StudySessionScreen extends ConsumerStatefulWidget {
  final String categoryId;
  const StudySessionScreen({super.key, required this.categoryId});

  @override
  ConsumerState<StudySessionScreen> createState() => _StudySessionScreenState();
}

class _StudySessionScreenState extends ConsumerState<StudySessionScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  final int _totalCards = 10;
  double _progress = 0.1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoloTheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(), // Force interaction
                onPageChanged: (idx) => setState(() => _currentIndex = idx),
                itemCount: _totalCards,
                itemBuilder: (context, index) {
                  return _buildStudyCard();
                },
              ),
            ),
            _buildActionArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close_rounded)),
              Text("${_currentIndex + 1} / $_totalCards", style: const TextStyle(fontWeight: FontWeight.bold)),
              const Icon(Icons.more_horiz_rounded, color: Colors.transparent),
            ],
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: _progress,
            backgroundColor: const Color(0xFFE5E7EB),
            color: VoloTheme.accent,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }

  Widget _buildStudyCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: VoloTheme.subtleShadow,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("MAG IK", style: TextStyle(fontSize: 42, fontWeight: FontWeight.w900, color: VoloTheme.primary)),
              const SizedBox(height: 8),
              const Text("Yapabilir miyim?", style: TextStyle(fontSize: 20, color: Color(0xFF6B7280))),
              const SizedBox(height: 48),
              const Divider(color: Color(0xFFF3F4F6)),
              const SizedBox(height: 32),
              const Text("Mag ik hier zitten?", style: TextStyle(fontSize: 22, color: VoloTheme.primary, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              const Text("Buraya oturabilir miyim?", style: TextStyle(fontSize: 16, color: Color(0xFF9CA3AF))),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionArea() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Cümleyi Yüksek Sesle Oku", style: TextStyle(fontWeight: FontWeight.bold, color: VoloTheme.primary)),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _sessionButton(
                  "ZORLANDIM", 
                  VoloTheme.error.withOpacity(0.1), 
                  VoloTheme.error,
                  () => _nextTask(0.3),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _sessionButton(
                  "KOLAYDI", 
                  VoloTheme.success.withOpacity(0.1), 
                  VoloTheme.success,
                  () => _nextTask(0.1),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sessionButton(String label, Color bg, Color text, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: text,
        elevation: 0,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  void _nextTask(double progressInc) {
    if (_currentIndex < _totalCards - 1) {
      _pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeOutQuart);
      setState(() {
        _progress += progressInc;
        if (_progress > 1.0) _progress = 1.0;
      });
    } else {
      // Session Complete logic
      Navigator.pop(context);
    }
  }
}
