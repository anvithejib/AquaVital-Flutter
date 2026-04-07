import '../models/health_log_model.dart';
import '../models/ai_insight_model.dart';

/// Wellness Agent - Observes sleep, mood, exercise patterns
class WellnessAgent {
  final int userId;

  WellnessAgent({required this.userId});

  /// Analyze wellness patterns and generate suggestions
  AIInsightModel? analyzeWellnessPattern({
    required List<HealthLogModel> last7DaysLogs,
    required HealthLogModel? todayLog,
  }) {
    if (last7DaysLogs.isEmpty) return null;

    // Sleep pattern analysis
    final sleepLogs = last7DaysLogs.where((log) => log.sleepHours != null).toList();
    if (sleepLogs.isNotEmpty) {
      final avgSleep = sleepLogs.fold<double>(0, (sum, log) => sum + log.sleepHours!) / sleepLogs.length;
      
      // Low sleep for 3+ days
      final lowSleepDays = sleepLogs.where((log) => log.sleepHours! < 6).length;
      if (lowSleepDays >= 3) {
        return AIInsightModel(
          userId: userId,
          insightType: 'wellness',
          title: '😴 Sleep Pattern Alert',
          message: 'Your sleep was low for $lowSleepDays days this week. Consider setting a lighter goal today - maybe aim for just 30 minutes of wind-down time before bed.',
          confidence: 80,
          createdAt: DateTime.now(),
        );
      }

      if (avgSleep < 6.5) {
        return AIInsightModel(
          userId: userId,
          insightType: 'wellness',
          title: '🌙 Sleep Improvement Suggestion',
          message: 'Your average sleep this week was ${avgSleep.toStringAsFixed(1)} hours. Try setting a consistent bedtime alarm to improve your rest.',
          confidence: 70,
          createdAt: DateTime.now(),
        );
      }
    }

    // Mood trend analysis
    final moodLogs = last7DaysLogs.where((log) => log.moodScore != null).toList();
    if (moodLogs.length >= 3) {
      final recentMoods = moodLogs.take(3).map((log) => log.moodScore!).toList();
      final avgMood = recentMoods.reduce((a, b) => a + b) / recentMoods.length;

      if (avgMood <= 2) {
        return AIInsightModel(
          userId: userId,
          insightType: 'wellness',
          title: '💙 Wellness Check-In',
          message: 'Your mood has been lower than usual lately. Remember to take breaks, stay hydrated, and consider a short walk outside. Small steps matter!',
          confidence: 65,
          createdAt: DateTime.now(),
        );
      }
    }

    // Exercise and hydration correlation
    if (todayLog != null && todayLog.exerciseMinutes != null && todayLog.exerciseMinutes! > 0) {
      return AIInsightModel(
        userId: userId,
        insightType: 'wellness',
        title: '🏃 Great Exercise Day!',
        message: 'You logged ${todayLog.exerciseMinutes} minutes of exercise today. Don\'t forget to increase your water intake to stay properly hydrated!',
        confidence: 85,
        createdAt: DateTime.now(),
      );
    }

    // Consistency praise
    final daysWithLogs = last7DaysLogs.length;
    if (daysWithLogs >= 6) {
      return AIInsightModel(
        userId: userId,
        insightType: 'wellness',
        title: '⭐ Consistency Champion!',
        message: 'You\'ve been tracking your wellness consistently this week ($daysWithLogs/7 days). This kind of awareness is the first step to lasting habits!',
        confidence: 90,
        createdAt: DateTime.now(),
      );
    }

    return null;
  }

  /// Generate simple daily suggestion based on incomplete data
  String? generateDailySuggestion({
    required HealthLogModel? todayLog,
    required int waterIntake,
    required int waterGoal,
  }) {
    if (todayLog == null) return null;

    final suggestions = <String>[];

    if (todayLog.sleepHours != null && todayLog.sleepHours! < 7) {
      suggestions.add('Try to get 30 minutes more sleep tonight.');
    }

    if (waterIntake < waterGoal * 0.5) {
      suggestions.add('You\'re halfway to your water goal. Keep sipping!');
    }

    if (todayLog.exerciseMinutes == null || todayLog.exerciseMinutes! == 0) {
      suggestions.add('Consider a 10-minute walk today if you haven\'t moved much.');
    }

    if (todayLog.moodScore != null && todayLog.moodScore! <= 2) {
      suggestions.add('Take a moment to breathe deeply and appreciate your progress.');
    }

    return suggestions.isEmpty ? null : suggestions.join(' ');
  }

  /// Calculate wellness score (1-100)
  int calculateWellnessScore({
    required double? sleepHours,
    required int? moodScore,
    required int? exerciseMinutes,
    required int waterProgress, // percentage
  }) {
    int score = 50; // Base score

    // Sleep contribution (0-20 points)
    if (sleepHours != null) {
      if (sleepHours >= 7 && sleepHours <= 9) {
        score += 20;
      } else if (sleepHours >= 6) {
        score += 10;
      }
    }

    // Mood contribution (0-20 points)
    if (moodScore != null) {
      score += (moodScore - 1) * 5; // 1-5 scale → 0-20
    }

    // Exercise contribution (0-15 points)
    if (exerciseMinutes != null) {
      if (exerciseMinutes >= 30) {
        score += 15;
      } else if (exerciseMinutes >= 15) {
        score += 10;
      } else if (exerciseMinutes > 0) {
        score += 5;
      }
    }

    // Water contribution (0-15 points)
    score += (waterProgress / 100 * 15).toInt();

    return score.clamp(0, 100);
  }
}
