import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'analytics_service.dart';

// --- ANALYSIS ---
// Logic: Separating gamification from the exercise engine to keep classes focused.
// XP Calculation: Base XP + Streak Bonus.
// Streak Logic: Reset if last activity was > 48 hours ago. Increment if it was yesterday.

class UserStats {
  final int xp;
  final int streakDays;
  final DateTime? lastActivity;

  UserStats({this.xp = 0, this.streakDays = 0, this.lastActivity});

  UserStats copyWith({int? xp, int? streakDays, DateTime? lastActivity}) {
    return UserStats(
      xp: xp ?? this.xp,
      streakDays: streakDays ?? this.streakDays,
      lastActivity: lastActivity ?? this.lastActivity,
    );
  }
}

class GamificationNotifier extends StateNotifier<UserStats> {
  GamificationNotifier() : super(UserStats());

  void onExerciseComplete(int quality) {
    // 1. Calculate XP
    int earnedXP = (quality * 10) + (state.streakDays * 2);
    
    // 2. Update Streak
    DateTime now = DateTime.now();
    int newStreak = state.streakDays;

    if (state.lastActivity == null) {
      newStreak = 1;
    } else {
      final difference = now.difference(state.lastActivity!).inHours;
      if (difference > 48) {
        newStreak = 1; // Reset streak
      } else if (difference > 20) {
        newStreak += 1; // It's a new day
      }
    }

    state = state.copyWith(
      xp: state.xp + earnedXP,
      streakDays: newStreak,
      lastActivity: now,
    );

    // 3. Log to Analytics
    VoloAnalytics.instance.logEvent('exercise_complete', {
      'earned_xp': earnedXP,
      'total_xp': state.xp,
      'streak': state.streakDays,
    });
  }
}

final gamificationProvider = StateNotifierProvider<GamificationNotifier, UserStats>((ref) {
  return GamificationNotifier();
});
