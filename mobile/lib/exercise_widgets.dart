import 'package:flutter/material.dart';
import 'design_system.dart';

// --- ANALYSIS ---
// UX: Progressive Disclosure & Direct Feedback.
// FillInTheBlank: Uses a 'cloze' deletion pattern to trigger memory retrieval.
// WordSorting: Manipulating the physical order of words helps internalize grammar/syntax.
// ListenRepeat: Immediate sensory feedback. We use 'Fuzzy Matching' to tolerate small accent variations.

// 1. FILL IN THE BLANK
class FillInTheBlankExercise extends StatelessWidget {
  final String sentence; // "I'd like to ____ a coffee."
  final List<String> options;
  final Function(String) onOptionSelected;

  const FillInTheBlankExercise({
    super.key,
    required this.sentence,
    required this.options,
    required this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        VoloCard(
          child: Text(
            sentence,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, height: 1.6, fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(height: 40),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: options.map((option) => _buildOptionChip(option)).toList(),
        ),
      ],
    );
  }

  Widget _buildOptionChip(String text) {
    return InkWell(
      onTap: () => onOptionSelected(text),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: VoloDesignSystem.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

// 2. WORD SORTING
class WordSortingExercise extends StatelessWidget {
  final List<String> scrambledWords;
  final List<String> selectedWords;
  final Function(String) onWordTapped;

  const WordSortingExercise({
    super.key,
    required this.scrambledWords,
    required this.selectedWords,
    required this.onWordTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          minHeight: 120,
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: VoloDesignSystem.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFF3F4F6), width: 2),
          ),
          child: Wrap(
            spacing: 8,
            children: selectedWords.map((w) => Chip(label: Text(w))).toList(),
          ),
        ),
        const SizedBox(height: 40),
        Wrap(
          spacing: 10,
          children: scrambledWords.map((word) {
            return ActionChip(
              onPressed: () => onWordTapped(word),
              label: Text(word),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// 3. LISTEN & REPEAT
class ListenRepeatExercise extends StatelessWidget {
  final String targetSentence;
  final bool isListening;
  final VoidCallback onMicPressed;
  final double similarityScore; // 0.0 to 1.0

  const ListenRepeatExercise({
    super.key,
    required this.targetSentence,
    required this.isListening,
    required this.onMicPressed,
    this.similarityScore = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        VoloCard(
          child: Text(
            targetSentence,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 60),
        GestureDetector(
          onTap: onMicPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isListening ? Colors.red.withOpacity(0.1) : VoloDesignSystem.accent.withOpacity(0.1),
              border: Border.all(
                color: isListening ? Colors.red : VoloDesignSystem.accent,
                width: 2,
              ),
            ),
            child: Icon(
              isListening ? Icons.graphic_eq : Icons.mic_rounded,
              size: 48,
              color: isListening ? Colors.red : VoloDesignSystem.accent,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          isListening ? "Dinleniyor..." : "Bas ve Tekrarla",
          style: TextStyle(
            color: isListening ? Colors.red : VoloDesignSystem.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (similarityScore > 0) ...[
          const SizedBox(height: 20),
          Text(
            "Doğruluk: %${(similarityScore * 100).toInt()}",
            style: TextStyle(
              color: similarityScore > 0.8 ? Colors.green : Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),
        ]
      ],
    );
  }
}
