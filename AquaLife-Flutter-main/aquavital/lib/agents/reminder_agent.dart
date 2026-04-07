import 'package:flutter/material.dart';
import '../models/reminder_model.dart';
import '../models/ai_insight_model.dart';

/// Reminder Agent - Decides best reminder timing and learns from behavior
class ReminderAgent {
  final int userId;

  ReminderAgent({required this.userId});

  /// Analyze reminder effectiveness and suggest optimal timing
  AIInsightModel? analyzeReminderEffectiveness({
    required List<ReminderModel> reminders,
    required int totalRemindersSent,
    required int totalRemindersAcknowledged,
  }) {
    if (totalRemindersSent == 0) return null;

    final responseRate = (totalRemindersAcknowledged / totalRemindersSent) * 100;

    if (responseRate < 30) {
      return AIInsightModel(
        userId: userId,
        insightType: 'reminder',
        title: '🔔 Reminder Optimization',
        message: 'Your reminder response rate is low (${responseRate.toInt()}%). Consider adjusting reminder times or reducing frequency to avoid notification fatigue.',
        confidence: 75,
        createdAt: DateTime.now(),
      );
    }

    // Check for reminder overload
    if (reminders.length > 5) {
      return AIInsightModel(
        userId: userId,
        insightType: 'reminder',
        title: '📵 Too Many Reminders?',
        message: 'You have ${reminders.length} active reminders. Try keeping only the most important ones to stay focused.',
        confidence: 60,
        createdAt: DateTime.now(),
      );
    }

    return null;
  }

  /// Suggest optimal reminder times based on user patterns
  List<TimeOfDay> suggestReminderTimes({
    required List<DateTime> recentLogTimes,
    required String reminderType,
    required int minGapHours, // minimum hours between reminders
  }) {
    if (recentLogTimes.isEmpty) {
      // Default suggestions based on type
      switch (reminderType) {
        case 'water':
          return const [
            TimeOfDay(hour: 9, minute: 0),
            TimeOfDay(hour: 12, minute: 0),
            TimeOfDay(hour: 15, minute: 0),
            TimeOfDay(hour: 18, minute: 0),
          ];
        case 'health':
          return const [
            TimeOfDay(hour: 8, minute: 0),
            TimeOfDay(hour: 21, minute: 0),
          ];
        case 'wellness':
          return const [
            TimeOfDay(hour: 12, minute: 0),
          ];
        default:
          return const [TimeOfDay(hour: 10, minute: 0)];
      }
    }

    // Find gaps in logging behavior
    final sortedTimes = List<DateTime>.from(recentLogTimes)..sort();
    final suggestedTimes = <TimeOfDay>[];

    for (int i = 0; i < sortedTimes.length - 1; i++) {
      final gap = sortedTimes[i + 1].difference(sortedTimes[i]);
      if (gap.inHours > minGapHours) {
        // Suggest reminder in the middle of the gap
        final midPoint = sortedTimes[i].add(gap ~/ 2);
        suggestedTimes.add(TimeOfDay(hour: midPoint.hour, minute: midPoint.minute));
      }
    }

    return suggestedTimes.take(4).toList(); // Max 4 suggestions
  }

  /// Determine if reminder should be silent or active
  String determineReminderMode({
    required int recentResponseRate,
    required int hourOfDay,
  }) {
    // Quiet hours (10 PM - 7 AM)
    if (hourOfDay >= 22 || hourOfDay < 7) {
      return 'silent';
    }

    // Low response rate - use active reminders
    if (recentResponseRate < 40) {
      return 'active';
    }

    // Normal response rate - use standard mode
    return 'standard';
  }

  /// Calculate reminder priority (1-10)
  int calculateReminderPriority({
    required String reminderType,
    required int hoursSinceLastLog,
    required bool isGoalAtRisk,
  }) {
    int priority = 5; // Base priority

    // Type-based priority
    switch (reminderType) {
      case 'water':
        priority += 2; // Water is core feature
        break;
      case 'health':
        priority += 1;
        break;
      case 'wellness':
        priority += 0;
        break;
    }

    // Time-based urgency
    if (hoursSinceLastLog > 4) {
      priority += 2;
    } else if (hoursSinceLastLog > 2) {
      priority += 1;
    }

    // Goal risk
    if (isGoalAtRisk) {
      priority += 2;
    }

    return priority.clamp(1, 10);
  }
}
