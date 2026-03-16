import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'design_system.dart';
import 'main.dart';

class WordsListScreen extends ConsumerStatefulWidget {
  const WordsListScreen({super.key});

  @override
  ConsumerState<WordsListScreen> createState() => _WordsListScreenState();
}

class _WordsListScreenState extends ConsumerState<WordsListScreen> {
  List<dynamic> _allWords = [];
  List<dynamic> _displayWords = [];
  bool _isLoading = true;
  String _activeCategory = "Social";
  final FlutterTts _tts = FlutterTts();
  bool _isHuntMode = false;

  @override
  void initState() {
    super.initState();
    _loadWords();
    _initTts();
  }

  Future<void> _initTts() async {
    final targetLang = ref.read(selectedLangProvider);
    String ttsLang = targetLang == "de" ? "de-DE" : targetLang == "nl" ? "nl-NL" : "en-US";
    await _tts.setLanguage(ttsLang);
  }

  Future<void> _loadWords() async {
    try {
      final String response = await rootBundle.loadString('assets/data/ultimate_words_db.json');
      final data = await json.decode(response);
      final langCode = ref.read(selectedLangProvider);
      setState(() {
        _allWords = data[langCode]['core'] ?? [];
        _filterCategory("Social"); // Default
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  void _filterCategory(String cat) {
    setState(() {
      _activeCategory = cat;
      _isHuntMode = false;
      _displayWords = _allWords.where((w) => w['ctx'] == cat).toList();
    });
  }

  void _startHunt() {
    final shuffled = [..._allWords]..shuffle();
    setState(() {
      _isHuntMode = true;
      _activeCategory = "Hunt";
      _displayWords = shuffled.take(20).toList();
    });
  }

  Future<void> _speak(String text) async {
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    final categories = _allWords.map((e) => e['ctx'] as String).toSet().toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close_rounded, color: Colors.grey, size: 32)),
        title: const Text("VOCABULARY HUB", style: TextStyle(color: VoloTheme.textDark, fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: -0.5)),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : Column(
          children: [
            // Tab Selector
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: _tabBtn("LISTS", !_isHuntMode, () => _filterCategory(categories.first)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _tabBtn("HUNT", _isHuntMode, _startHunt),
                  ),
                ],
              ),
            ),
            
            // Category Chips
            if (!_isHuntMode)
              Container(
                color: Colors.white,
                padding: const EdgeInsets.only(bottom: 12),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: categories.map((c) => _catChip(c)).toList(),
                  ),
                ),
              ),

            // Words List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(24),
                itemCount: _displayWords.length,
                itemBuilder: (context, index) => _buildWordCard(_displayWords[index]),
              ),
            ),
          ],
        ),
    );
  }

  Widget _tabBtn(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? (label == "HUNT" ? const Color(0xFF58CC02) : const Color(0xFFFF9600)) : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border(bottom: BorderSide(color: active ? (label == "HUNT" ? const Color(0xFF46A302) : const Color(0xFFE68700)) : Colors.grey[300]!, width: 4)),
        ),
        child: Text(label, style: TextStyle(color: active ? Colors.white : Colors.grey, fontWeight: FontWeight.w900, fontSize: 14)),
      ),
    );
  }

  Widget _catChip(String label) {
    bool active = _activeCategory == label;
    return GestureDetector(
      onTap: () => _filterCategory(label),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: active ? const Color(0xFFFF9600).withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: active ? const Color(0xFFFF9600) : Colors.grey.withOpacity(0.2), width: 2),
        ),
        child: Text(label, style: TextStyle(color: active ? const Color(0xFFFF9600) : Colors.grey, fontWeight: FontWeight.w900, fontSize: 11)),
      ),
    );
  }

  Widget _buildWordCard(dynamic item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(32), 
        border: Border(bottom: BorderSide(color: Colors.grey[200]!, width: 6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(item['w']!, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: VoloTheme.textDark, letterSpacing: -1.0, fontStyle: FontStyle.italic)),
               GestureDetector(
                 onTap: () => _speak(item['w']!),
                 child: Container(
                   padding: const EdgeInsets.all(12),
                   decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))]),
                   child: const Icon(Icons.volume_up_rounded, color: Colors.blue, size: 28),
                 ),
               ),
            ],
          ),
          const SizedBox(height: 4),
          Text(item['tr']!.toUpperCase(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFFFF9600), fontStyle: FontStyle.italic, letterSpacing: 0.5)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(color: const Color(0xFFF7F7F7), borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.withOpacity(0.05))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("\"${item['s']!}\"", style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.black87, fontStyle: FontStyle.italic)),
                const SizedBox(height: 8),
                Text("(${item['str']!})", style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w900)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
