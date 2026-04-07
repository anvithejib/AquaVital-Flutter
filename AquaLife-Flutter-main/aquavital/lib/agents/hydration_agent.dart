import '../models/water_log_model.dart';
import '../models/ai_insight_model.dart';

/// Hydration Agent - Analyzes drinking behavior and suggests better water timing
class HydrationAgent {
  final int userId;

  HydrationAgent({required this.userId});

  /// Analyze water intake pattern for the day
  AIInsightModel? analyzeDailyPattern({
    required List<WaterLogModel> todayLogs,
    required int dailyGoal,
    required int currentHour,
  }) {
    if (todayLogs.isEmpty) {
      // No logs today - early warning
      if (currentHour >= 10) {
        return AIInsightModel(
          userId: userId,
          insightType: 'hydration',
          title: '💧 Start Your Hydration Day',
          message: 'You haven\'t logged any water yet today. Try starting with a glass of water to kick off your hydration goal!',
          confidence: 70,
          createdAt: DateTime.now(),
        );
      }
      return null;
    }

    final totalIntake = todayLogs.fold<int>(0, (sum, log) => sum + log.amountMl);
    final progress = (totalIntake / dailyGoal) * 100;

    // Afternoon slump detection
    if (currentHour >= 14 && currentHour <= 16) {
      final afternoonLogs = todayLogs.where((log) => log.hourOfDay >= 12 && log.hourOfDay <= 16).toList();
      final afternoonIntake = afternoonLogs.fold<int>(0, (sum, log) => sum + log.amountMl);
      
      if (afternoonIntake < dailyGoal * 0.2 && progress < 50) {
        return AIInsightModel(
          userId: userId,
          insightType: 'hydration',
          title: '⏰ Afternoon Hydration Alert',
          message: 'You usually drink less water in the afternoon. Consider setting a reminder at 3 PM to stay on track with your daily goal.',
          confidence: 75,
          createdAt: DateTime.now(),
        );
      }
    }

    // Behind schedule detection
    if (currentHour >= 18 && progress < 60) {
      return AIInsightModel(
        userId: userId,
        insightType: 'hydration',
        title: '📊 Behind Your Goal',
        message: 'You\'re at ${progress.toInt()}% of your daily water goal with a few hours left. Try to drink ${dailyGoal - totalIntake}ml more to reach your target!',
        confidence: 85,
        createdAt: DateTime.now(),
      );
    }

    // Goal achieved celebration
    if (progress >= 100) {
      return AIInsightModel(
        userId: userId,
        insightType: 'hydration',
        title: '🎉 Hydration Goal Achieved!',
        message: 'Great job! You\'ve reached your daily water intake goal of ${dailyGoal}ml. Keep up the excellent hydration habit!',
        confidence: 95,
        createdAt: DateTime.now(),
      );
    }

    return null;
  }

  /// Suggest adaptive water goal based on recent patterns
  int suggestWaterGoal({
    required List<int> last7DaysIntake,
  }) {
    if (last7DaysIntake.isEmpty) return 2000;

    final avg = last7DaysIntake.reduce((a, b) => a + b) / last7DaysIntake.length;
    
    // If consistently above goal, maintain; if below, suggest gradual increase
    if (avg >= 2000) {
      return (avg * 1.05).round(); // 5% increase
    } else if (avg >= 1500) {
      return 2000; // Standard goal
    } else {
      return 1500; // Easier goal for beginners
    }
  }

  /// Generate end-of-day hydration summary
  String generateDaySummary({
    required int totalIntake,
    required int dailyGoal,
    required int logCount,
  }) {
    final progress = (totalIntake / dailyGoal) * 100;
    
    if (progress >= 100) {
      return 'Excellent! You drank ${totalIntake}ml today - goal achieved! 🎉';
    } else if (progress >= 75) {
      return 'Good progress! You drank ${totalIntake}ml today (${progress.toInt()}%). Almost there!';
    } else if (progress >= 50) {
      return 'You drank ${totalIntake}ml today (${progress.toInt()}%). Try to increase intake tomorrow.';
    } else {
      return 'Today you drank ${totalIntake}ml (${progress.toInt()}%). Consider setting reminders to stay hydrated.';
    }
  }

  /// Detect if exercise day needs extra hydration
  bool shouldIncreaseHydration({
    required int exerciseMinutes,
    required List<WaterLogModel> todayLogs,
  }) {
    if (exerciseMinutes < 30) return false;
    
    final totalIntake = todayLogs.fold<int>(0, (sum, log) => sum + log.amountMl);
    // Recommend extra 500ml for every 30 minutes of exercise
    return totalIntake < 2500;
  }
}
