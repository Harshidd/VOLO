import 'dart:math';

// --- ANALYSIS ---
// Algorithm: SuperMemo SM-2.
// Goal: Deterministic scheduling of reviews to maximize long-term retention.
// Input: 'quality' (0-5) representing user performance.
// Output: New interval, repetitions, and ease factor.

class SM2Result {
  final int interval;
  final int repetitions;
  final double easeFactor;

  SM2Result({
    required this.interval,
    required this.repetitions,
    required this.easeFactor,
  });
}

class SM2 {
  static SM2Result calculate({
    required int quality, // 0 (forgot) to 5 (excellent)
    required int prevInterval,
    required int prevRepetitions,
    required double prevEaseFactor,
  }) {
    int nextInterval;
    int nextRepetitions;
    double nextEaseFactor;

    if (quality >= 3) {
      if (prevRepetitions == 0) {
        nextInterval = 1;
      } else if (prevRepetitions == 1) {
        nextInterval = 6;
      } else {
        nextInterval = (prevInterval * prevEaseFactor).round();
      }
      nextRepetitions = prevRepetitions + 1;
    } else {
      nextRepetitions = 0;
      nextInterval = 1;
    }

    // Ease Factor formula
    nextEaseFactor = prevEaseFactor + (0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02));
    nextEaseFactor = max(1.3, nextEaseFactor); // Minimum ease factor is 1.3

    return SM2Result(
      interval: nextInterval,
      repetitions: nextRepetitions,
      easeFactor: nextEaseFactor,
    );
  }
}
