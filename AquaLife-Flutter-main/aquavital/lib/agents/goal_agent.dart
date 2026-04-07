import '../models/goal_model.dart';
import '../models/ai_insight_model.dart';

/// Goal Agent - Adapts goals gradually based on performance
class GoalAgent {
  final int userId;

  GoalAgent({required this.userId});

  /// Suggest new goals based on habit consistency
  AIInsightModel? suggestAdaptiveGoal({
    required String goalType,
    required double currentValue,
    required double currentGoal,
    required int streak,
    required int missedDays,
    required String difficulty, // easy, medium, hard
  }) {
    // If consistently achieving goal, suggest increase
    if (streak >= 7 && currentValue >= currentGoal) {
      final increase = _calculateIncrease(currentGoal, goalType);
      return AIInsightModel(
        userId: userId,
        insightType: 'goal',
        title: '🎯 Level Up Your Goal!',
        message: 'You\'ve been crushing your $goalType goal for $streak days! Ready to try ${currentGoal + increase}? Small progress is still progress!',
        confidence: 80,
        createdAt: DateTime.now(),
      );
    }

    // If struggling, suggest easier target
    if (missedDays >= 3 && difficulty != 'easy') {
      final decrease = _calculateDecrease(currentGoal, goalType);
      return AIInsightModel(
        userId: userId,
        insightType: 'goal',
        title: '📊 Easier Target Suggestion',
        message: 'You\'ve missed $missedDays days this week. How about trying a more achievable goal of ${currentGoal - decrease}? Consistency matters more than perfection!',
        confidence: 70,
        createdAt: DateTime.now(),
      );
    }

    // New user - suggest beginner-friendly goal
    if (streak == 0 && missedDays == 0) {
      final beginnerGoal = _getBeginnerGoal(goalType);
      return AIInsightModel(
        userId: userId,
        insightType: 'goal',
        title: '🌱 Start Small, Win Big',
        message: 'Starting with a $goalType goal of $beginnerGoal is a great first step. You can always adjust as you build the habit!',
        confidence: 65,
        createdAt: DateTime.now(),
      );
    }

    return null;
  }

  /// Calculate tomorrow's target based on recent performance
  double calculateTomorrowTarget({
    required double recentAvg,
    required double currentGoal,
    required int streak,
  }) {
    if (streak >= 5) {
      // On a streak - gently push higher
      return (currentGoal * 1.05).clamp(currentGoal, currentGoal * 1.2);
    } else if (streak >= 3) {
      return currentGoal; // Maintain
    } else {
      // Struggling - suggest easier target
      return (recentAvg * 1.1).clamp(recentAvg, currentGoal);
    }
  }

  /// Generate goal adjustment suggestion
  GoalModel suggestGoalAdjustment({
    required GoalModel currentGoal,
    required double recentPerformance,
    required int streak,
  }) {
    double newTarget = currentGoal.targetValue;

    if (streak >= 7 && recentPerformance >= currentGoal.targetValue) {
      // Increase by 10%
      newTarget = currentGoal.targetValue * 1.1;
    } else if (streak <= 2 && recentPerformance < currentGoal.targetValue * 0.7) {
      // Decrease by 10%
      newTarget = currentGoal.targetValue * 0.9;
    }

    return currentGoal.copyWith(
      targetValue: newTarget,
      startDate: DateTime.now(),
      endDate: currentGoal.endDate,
    );
  }

  /// Get beginner-friendly goal value
  double _getBeginnerGoal(String goalType) {
    switch (goalType) {
      case 'water':
        return 1500; // ml
      case 'sleep':
        return 7; // hours
      case 'exercise':
        return 15; // minutes
      case 'mood':
        return 3; // score 1-5
      case 'weight':
        return 70; // kg - placeholder
      default:
        return 0;
    }
  }

  /// Calculate increase amount for goal
  double _calculateIncrease(double currentGoal, String goalType) {
    switch (goalType) {
      case 'water':
        return 250; // +250ml
      case 'sleep':
        return 0.5; // +30 minutes
      case 'exercise':
        return 5; // +5 minutes
      case 'mood':
        return 0.5; // +0.5 score
      default:
        return currentGoal * 0.1; // 10%
    }
  }

  /// Calculate decrease amount for goal
  double _calculateDecrease(double currentGoal, String goalType) {
    switch (goalType) {
      case 'water':
        return 250; // -250ml
      case 'sleep':
        return 0.5; // -30 minutes
      case 'exercise':
        return 5; // -5 minutes
      case 'mood':
        return 0.5; // -0.5 score
      default:
        return currentGoal * 0.1; // 10%
    }
  }
}
