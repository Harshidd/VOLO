import 'package:flutter/material.dart';
import 'design_system.dart';

// --- ANALYSIS ---
// UX Strategy: Information Hierarchy. 
// The Word is the hero, followed by the Context (for cognitive anchoring), 
// and finally the AI-generated sentence (for practical application).
// Action: The TTS button is placed discreetly to avoid clutter but is easily accessible.

class WordCard extends StatelessWidget {
  final String word;
  final String translation;
  final String context;
  final String sentence;
  final VoidCallback onPlayTts;

  const WordCard({
    super.key,
    required this.word,
    required this.translation,
    required this.context,
    required this.sentence,
    required this.onPlayTts,
  });

  @override
  Widget build(BuildContext context) {
    return VoloCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: VoloDesignSystem.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  context.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: VoloDesignSystem.textSecondary,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              IconButton(
                onPressed: onPlayTts,
                icon: const Icon(Icons.volume_up_rounded, size: 20),
                color: VoloDesignSystem.accent,
                style: IconButton.styleFrom(
                  backgroundColor: VoloDesignSystem.surface,
                  padding: const EdgeInsets.all(8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            word,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: VoloDesignSystem.textPrimary,
              letterSpacing: -1,
            ),
          ),
          Text(
            translation,
            style: const TextStyle(
              fontSize: 18,
              color: VoloDesignSystem.textSecondary,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 24),
          const Divider(color: Color(0xFFF3F4F6), height: 1),
          const SizedBox(height: 20),
          Text(
            sentence,
            style: const TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              color: VoloDesignSystem.textPrimary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
