import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'design_system.dart';
import 'main.dart';

class PracticeIntroScreen extends ConsumerWidget {
  const PracticeIntroScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scenarioId = ref.watch(activeScenarioProvider);
    return Scaffold(
      backgroundColor: VoloTheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("MISSION START", style: TextStyle(color: VoloTheme.primary, fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: 12)),
              const SizedBox(height: 12),
              Text(scenarioId.toUpperCase(), textAlign: TextAlign.center, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: VoloTheme.textDark)),
              const SizedBox(height: 48),
              _infoTile(Icons.forum_rounded, "10-Step Deep Dialogue"),
              _infoTile(Icons.mic_rounded, "Interactive Speech Training"),
              _infoTile(Icons.hearing_rounded, "Real-world Feedback"),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/practice_session'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: VoloTheme.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 64),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  elevation: 8,
                ),
                child: const Text("READY TO GO", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: VoloTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: Icon(icon, color: VoloTheme.primary, size: 24),
          ),
          const SizedBox(width: 20),
          Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: VoloTheme.textDark)),
        ],
      ),
    );
  }
}

class PracticeSessionEngine extends ConsumerStatefulWidget {
  const PracticeSessionEngine({super.key});

  @override
  ConsumerState<PracticeSessionEngine> createState() => _PracticeSessionEngineState();
}

class _PracticeSessionEngineState extends ConsumerState<PracticeSessionEngine> {
  int _stepIndex = 0;
  dynamic _scenarioData;
  List<dynamic> _steps = [];
  bool _isLoading = true;
  bool _feedbackSuccess = false;
  String _selectedOption = "";
  
  // Speech Logic
  final SpeechToText _speech = SpeechToText();
  final FlutterTts _tts = FlutterTts();
  bool _isListening = false;
  String _lastWords = "";
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadMission();
    _initSpeech();
  }

  Future<void> _initSpeech() async {
    await _speech.initialize(
      onError: (err) => setState(() { _isListening = false; _hasError = true; }),
      onStatus: (status) => debugPrint("Speech Status: $status"),
    );
    final targetLang = ref.read(selectedLangProvider);
    String ttsLang = targetLang == "de" ? "de-DE" : targetLang == "nl" ? "nl-NL" : "en-US";
    await _tts.setLanguage(ttsLang);
  }

  Future<void> _loadMission() async {
    final String response = await rootBundle.loadString('assets/data/missions_db.json');
    final data = await json.decode(response);
    final targetLang = ref.read(selectedLangProvider);
    final scenarioId = ref.read(activeScenarioProvider);
    
    setState(() {
      _scenarioData = data[targetLang][scenarioId];
      _steps = _scenarioData['steps'];
      _isLoading = false;
    });
  }

  void _nextStep() async {
    await _tts.stop();
    if (_stepIndex < _steps.length - 1) {
      setState(() {
        _stepIndex++;
        _feedbackSuccess = false;
        _selectedOption = "";
        _lastWords = "";
      });
    } else {
      Navigator.pushReplacementNamed(context, '/practice_result');
    }
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() { _isListening = true; _lastWords = ""; _hasError = false; });
        final targetLang = ref.read(selectedLangProvider);
        String localeId = targetLang == "de" ? "de_DE" : targetLang == "nl" ? "nl_NL" : "en_US";
        
        _speech.listen(
          localeId: localeId,
          onResult: (val) {
             setState(() {
               _lastWords = val.recognizedWords;
               if (!_feedbackSuccess) {
                  String target = _steps[_stepIndex]['target'].toString().toLowerCase().replaceAll(RegExp(r'[^\w\s]'), '');
                  String said = _lastWords.toLowerCase().replaceAll(RegExp(r'[^\w\s]'), '');
                  
                  // Check if major words match (A2 level tolerance)
                  List<String> targetWords = target.split(' ');
                  int matches = targetWords.where((w) => said.contains(w)).length;
                  
                  if (matches >= (targetWords.length * 0.5).ceil() || said.contains(target)) {
                    _feedbackSuccess = true;
                    _isListening = false;
                    _speech.stop();
                  }
               }
             });
          },
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  Future<void> _speak(String text) async {
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final step = _steps[_stepIndex];

    return Scaffold(
      backgroundColor: VoloTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // Progress Bar
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                   Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close_rounded, size: 28)),
                      Text(_scenarioData['title'].toUpperCase(), style: const TextStyle(color: VoloTheme.textDark, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                      const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: List.generate(_steps.length, (idx) {
                      return Expanded(
                        child: Container(
                          height: 6,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            color: idx <= _stepIndex ? VoloTheme.primary : Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(color: VoloTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(100)),
                      child: Text(step['instruct'].toUpperCase(), style: const TextStyle(color: VoloTheme.primary, fontWeight: FontWeight.black, fontSize: 10)),
                    ),
                    const SizedBox(height: 40),
                    
                    if (step['type'] == 'listen') _buildListenStep(step) else _buildSpeakStep(step),
                    
                    const Spacer(),
                    if (_feedbackSuccess) _buildSuccessBanner(),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24.0),
              child: _buildActionButton(step),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListenStep(dynamic step) {
    return Column(
      children: [
         GestureDetector(
           onTap: () => _speak(step['phrase']),
           child: Container(
             padding: const EdgeInsets.all(24),
             decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: VoloTheme.softShadow),
             child: const Icon(Icons.volume_up_rounded, color: VoloTheme.primary, size: 48),
           ),
         ),
         const SizedBox(height: 32),
         Text("\"${step['phrase']}\"", textAlign: TextAlign.center, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: VoloTheme.textDark, height: 1.2)),
         const SizedBox(height: 8),
         Text("(${step['phTr']})", textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.bold)),
         const SizedBox(height: 32),
         Column(
           children: (step['options'] as List).map((opt) => _optionCard(opt, (step['options'] as List)[0])).toList(),
         ),
      ],
    );
  }

  Widget _buildSpeakStep(dynamic step) {
    return Column(
      children: [
         Container(
           width: double.infinity,
           padding: const EdgeInsets.all(32),
           decoration: BoxDecoration(
             color: Colors.white, 
             borderRadius: BorderRadius.circular(40), 
             boxShadow: VoloTheme.softShadow, 
             border: Border.all(color: Colors.grey.withOpacity(0.05)),
           ),
           child: Column(
             children: [
               Text("\"${step['target']}\"", textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: VoloTheme.textDark, height: 1.2)),
               const SizedBox(height: 12),
               Container(
                 padding: const EdgeInsets.all(12),
                 decoration: BoxDecoration(color: VoloTheme.background, borderRadius: BorderRadius.circular(16)),
                 child: Text("(${step['targetTr']})", textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.bold)),
               ),
               if (_lastWords.isNotEmpty) ...[
                 const SizedBox(height: 24),
                 const Text("DUYULAN:", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.black, fontSize: 9, letterSpacing: 1)),
                 Text("\"$_lastWords\"", textAlign: TextAlign.center, style: const TextStyle(color: VoloTheme.primary, fontWeight: FontWeight.w900, fontSize: 16)),
               ]
             ],
           ),
         ),
         const SizedBox(height: 48),
         Text(_isListening ? "DINLENIYOR..." : (_hasError ? "TEKRAR DENE" : "KONUŞMAK İÇİN DOKUN"), style: const TextStyle(color: VoloTheme.textLight, fontSize: 10, fontWeight: FontWeight.black, letterSpacing: 2)),
      ],
    );
  }

  Widget _optionCard(String text, String correct) {
    bool isSelected = _selectedOption == text;
    bool isStepCorrect = text == correct;
    return GestureDetector(
      onTap: () {
        if (!_feedbackSuccess) {
           setState(() {
             _selectedOption = text;
             _feedbackSuccess = isStepCorrect;
           });
        }
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? (_feedbackSuccess ? Colors.green[50] : Colors.red[50]) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: isSelected ? (_feedbackSuccess ? Colors.green : Colors.red) : Colors.grey.withOpacity(0.1), width: 3),
        ),
        child: Text(text, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: isSelected ? (_feedbackSuccess ? Colors.green[900] : Colors.red[900]) : VoloTheme.textDark)),
      ),
    );
  }

  Widget _buildSuccessBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(28)),
      child: const Row(
        children: [
          Icon(Icons.check_circle_rounded, color: Colors.white, size: 28),
          SizedBox(width: 16),
          Text("Harika! Devam et.", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildActionButton(dynamic step) {
    if (step['type'] == 'speak') {
      return GestureDetector(
        onTap: _listen,
        child: Container(
          width: 90, height: 90,
          decoration: BoxDecoration(
            color: _feedbackSuccess ? Colors.green : (_isListening ? Colors.orange : VoloTheme.primary),
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: VoloTheme.primary.withOpacity(0.4), blurRadius: 25)],
          ),
          child: Icon(_feedbackSuccess ? Icons.check_rounded : Icons.mic_rounded, color: Colors.white, size: 40),
        ),
      );
    } else {
      return ElevatedButton(
        onPressed: _feedbackSuccess ? _nextStep : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: VoloTheme.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.grey[200],
          minimumSize: const Size(double.infinity, 72),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        ),
        child: Text(_stepIndex < _steps.length - 1 ? "SIRADAKİ ADIM" : "GÖREVİ TAMAMLA", style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
      );
    }
  }
}
