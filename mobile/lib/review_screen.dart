import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'design_system.dart';
import 'main.dart';

class ReviewScreen extends ConsumerStatefulWidget {
  const ReviewScreen({super.key});

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  List<dynamic> _reviewWords = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadReviewWords();
  }

  Future<void> _loadReviewWords() async {
    final String response = await rootBundle.loadString('assets/data/words_db.json');
    final data = await json.decode(response);
    final langCode = ref.read(selectedLangProvider);
    setState(() {
      // For now, take the first 3 words as 'Due for review'
      _reviewWords = data[langCode].take(3).toList();
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoloTheme.background,
      appBar: AppBar(
        title: const Text("Tekrar Et", style: TextStyle(fontWeight: FontWeight.bold, color: VoloTheme.textDark)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: VoloTheme.textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator(color: VoloTheme.primary))
        : _reviewWords.isEmpty 
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: _reviewWords.length,
              itemBuilder: (context, index) {
                final item = _reviewWords[index];
                return _buildReviewTile(item);
              },
            ),
      bottomNavigationBar: _reviewWords.isNotEmpty ? Padding(
        padding: const EdgeInsets.all(24.0),
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/practice_session'),
          style: ElevatedButton.styleFrom(
            backgroundColor: VoloTheme.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 64),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
          ),
          child: const Text("TEKRARI BAŞLAT", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ),
      ) : null,
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history_rounded, size: 80, color: VoloTheme.primary.withOpacity(0.2)),
          const SizedBox(height: 24),
          const Text("Tekrar edilecek kelime yok.", style: TextStyle(color: Color(0xFF6B7280))),
          const SizedBox(height: 8),
          const Text("Yeni kelimeler öğrendikçe burada görünür.", style: TextStyle(fontSize: 12, color: Color(0xFF9CA3AF))),
        ],
      ),
    );
  }

  Widget _buildReviewTile(dynamic item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: VoloTheme.subtleShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.timer_rounded, color: Colors.orange, size: 24),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['word'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: VoloTheme.textDark)),
                Text(item['tr'], style: const TextStyle(fontSize: 14, color: VoloTheme.textLight)),
              ],
            ),
          ),
          const Text("DUE", style: TextStyle(fontSize: 10, fontWeight: FontWeight.black, color: Colors.orange)),
        ],
      ),
    );
  }
}
