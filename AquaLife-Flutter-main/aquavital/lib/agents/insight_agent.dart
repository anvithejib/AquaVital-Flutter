import '../models/water_log_model.dart';
import '../models/health_log_model.dart';
import '../models/ai_insight_model.dart';
import '../models/streak_model.dart';

/// Insight Agent - Converts raw health data into readable insights
class InsightAgent {
  final int userId;

  InsightAgent({required this.userId});

  /// Generate daily insight card from raw data
  AIInsightModel? generateDailyInsight({
    required List<WaterLogModel> todayWaterLogs,
    required HealthLogModel? todayHealthLog,
    required List<StreakModel> streaks,
    required int waterGoal,
  }) {
    // Priority 1: Streak milestone
    for (final streak in streaks) {
      if (streak.currentStreak > 0 && streak.currentStreak % 7 == 0) {
        return AIInsightModel(
          userId: userId,
          insightType: 'insight',
          title: '🔥 ${streak.currentStreak}-Day ${streak.streakType.capitalize()} Streak!',
          message: 'Amazing consistency! You\'ve maintained your ${streak.streakType} habit for ${streak.currentStreak} days straight. Keep the momentum going!',
          confidence: 95,
          createdAt: DateTime.now(),
        );
      }
    }

    // Priority 2: Water progress insight
    if (todayWaterLogs.isNotEmpty) {
      final totalWater = todayWaterLogs.fold<int>(0, (sum, log) => sum + log.amountMl);
      final progress = (totalWater / waterGoal) * 100;

      if (progress >= 80 && progress < 100) {
        return AIInsightModel(
          userId: userId,
          insightType: 'insight',
          title: '💧 Almost There!',
          message: 'You\'re at ${progress.toInt()}% of your water goal today. Just ${(waterGoal - totalWater)}ml more to reach your target!',
          confidence: 80,
          createdAt: DateTime.now(),
        );
      }
    }

    // Priority 3: Exercise + hydration combo
    if (todayHealthLog?.exerciseMinutes != null && todayHealthLog!.exerciseMinutes! > 0) {
      final waterToday = todayWaterLogs.fold<int>(0, (sum, log) => sum + log.amountMl);
      if (waterToday < 2000) {
        return AIInsightModel(
          userId: userId,
          insightType: 'insight',
          title: '🏃 Hydration After Workout',
          message: 'Great exercise session today! Remember to drink extra water after working out. Aim for at least 500ml more.',
          confidence: 75,
          createdAt: DateTime.now(),
        );
      }
    }

    // Priority 4: Mood insight
    if (todayHealthLog?.moodScore != null) {
      final mood = todayHealthLog!.moodScore!;
      if (mood >= 4) {
        return AIInsightModel(
          userId: userId,
          insightType: 'insight',
          title: '😊 Positive Vibes!',
          message: 'Your mood score is great today! Keep doing what you\'re doing - hydration, movement, and rest all contribute to feeling good.',
          confidence: 70,
          createdAt: DateTime.now(),
        );
      }
    }

    // Priority 5: First log of the day encouragement
    if (todayWaterLogs.isEmpty && todayHealthLog == null) {
      return null; // No data yet, wait for first log
    }

    return AIInsightModel(
      userId: userId,
      insightType: 'insight',
      title: '📊 Daily Check-In',
      message: 'Your wellness journey continues! Every log you make helps build better habits. Keep tracking to see your progress over time.',
      confidence: 50,
      createdAt: DateTime.now(),
    );
  }

  /// Generate weekly summary insight
  String generateWeeklySummaryInsight({
    required double avgWaterIntake,
    required double avgSleepHours,
    required int totalExerciseMinutes,
    required double avgMoodScore,
    required int waterGoalAchievedDays,
    required int totalDaysTracked,
    required int waterGoal,
  }) {
    final trackingRate = totalDaysTracked / 7 * 100;
    final waterAchievementRate = waterGoalAchievedDays / totalDaysTracked.clamp(1, 7) * 100;

    final parts = <String>[];

    // Tracking consistency
    if (trackingRate >= 85) {
      parts.add('Excellent tracking consistency this week!');
    } else if (trackingRate >= 50) {
      parts.add('Good tracking effort this week.');
    } else {
      parts.add('Try to log more consistently next week for better insights.');
    }

    // Water performance
    if (waterAchievementRate >= 80) {
      parts.add('You hit your water goal on most days ($waterGoalAchievedDays/$totalDaysTracked days).');
    } else if (waterAchievementRate >= 50) {
      parts.add('You reached your water goal on $waterGoalAchievedDays out of $totalDaysTracked days.');
    } else {
      parts.add('Your water intake averaged ${avgWaterIntake.toInt()}ml/day. Try setting reminders to improve.');
    }

    // Sleep
    if (avgSleepHours > 0) {
      if (avgSleepHours >= 7) {
        parts.add('Great sleep average of ${avgSleepHours.toStringAsFixed(1)} hours!');
      } else if (avgSleepHours >= 6) {
        parts.add('Sleep averaged ${avgSleepHours.toStringAsFixed(1)} hours. Try to get closer to 7-8 hours.');
      } else {
        parts.add('Your sleep was low at ${avgSleepHours.toStringAsFixed(1)} hours. Prioritize rest next week.');
      }
    }

    // Exercise
    if (totalExerciseMinutes > 0) {
      parts.add('You exercised for $totalExerciseMinutes minutes total this week.');
    }

    // Mood
    if (avgMoodScore > 0) {
      if (avgMoodScore >= 4) {
        parts.add('Your mood was positive this week!');
      } else if (avgMoodScore >= 3) {
        parts.add('Your mood was moderate. Small daily improvements add up!');
      } else {
        parts.add('Consider activities that boost your mood - hydration, exercise, and good sleep help!');
      }
    }

    return parts.join(' ');
  }

  /// Calculate completion ratio for a habit
  double calculateCompletionRatio({
    required int currentValue,
    required int targetValue,
  }) {
    if (targetValue == 0) return 0;
    return (currentValue / targetValue).clamp(0.0, 1.0);
  }

  /// Detect trend changes in weekly data
  String detectTrend({
    required double currentWeekAvg,
    required double lastWeekAvg,
    required String metric,
  }) {
    final change = ((currentWeekAvg - lastWeekAvg) / lastWeekAvg.clamp(1, double.infinity)) * 100;

    if (change.abs() < 5) {
      return 'stable';
    } else if (change > 0) {
      return 'improving';
    } else {
      return 'declining';
    }
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}
