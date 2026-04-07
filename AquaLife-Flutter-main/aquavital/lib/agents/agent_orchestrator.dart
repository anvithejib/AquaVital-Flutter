import '../models/water_log_model.dart';
import '../models/health_log_model.dart';
import '../models/ai_insight_model.dart';
import '../models/streak_model.dart';
import '../models/reminder_model.dart';
import '../models/goal_model.dart';
import '../services/database_helper.dart';
import 'hydration_agent.dart';
import 'wellness_agent.dart';
import 'reminder_agent.dart';
import 'insight_agent.dart';
import 'goal_agent.dart';

/// Agent Orchestrator - Coordinates all AI agents and prevents conflicting advice
class AgentOrchestrator {
  final int userId;
  final DatabaseHelper _db = DatabaseHelper.instance;

  late final HydrationAgent _hydrationAgent;
  late final WellnessAgent _wellnessAgent;
  late final ReminderAgent _reminderAgent;
  late final InsightAgent _insightAgent;
  late final GoalAgent _goalAgent;

  AgentOrchestrator({required this.userId}) {
    _hydrationAgent = HydrationAgent(userId: userId);
    _wellnessAgent = WellnessAgent(userId: userId);
    _reminderAgent = ReminderAgent(userId: userId);
    _insightAgent = InsightAgent(userId: userId);
    _goalAgent = GoalAgent(userId: userId);
  }

  /// Run daily analysis and generate prioritized insights
  Future<List<AIInsightModel>> runDailyAnalysis() async {
    final insights = <AIInsightModel>[];
    final now = DateTime.now();
    final todayString = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    // Fetch required data
    final todayWaterLogs = await _db.getWaterLogsByDate(userId, todayString);
    final todayHealthLog = await _db.getHealthLogByDate(userId, todayString);
    final streaks = await _db.getAllStreaks(userId);
    final user = await _db.getUser(userId);
    final waterGoal = user?.dailyWaterGoal ?? 2000;

    // Get last 7 days data
    final weekAgo = now.subtract(const Duration(days: 7));
    final weekWaterLogs = await _db.getWaterLogsByRange(userId, weekAgo, now);
    final weekHealthLogs = await _db.getHealthLogsByRange(userId, weekAgo, now);

    // 1. Hydration Analysis
    final hydrationInsight = _hydrationAgent.analyzeDailyPattern(
      todayLogs: todayWaterLogs,
      dailyGoal: waterGoal,
      currentHour: now.hour,
    );
    if (hydrationInsight != null) {
      insights.add(hydrationInsight);
    }

    // 2. Wellness Analysis
    final wellnessInsight = _wellnessAgent.analyzeWellnessPattern(
      last7DaysLogs: weekHealthLogs,
      todayLog: todayHealthLog,
    );
    if (wellnessInsight != null) {
      insights.add(wellnessInsight);
    }

    // 3. Insight Generation
    final dailyInsight = _insightAgent.generateDailyInsight(
      todayWaterLogs: todayWaterLogs,
      todayHealthLog: todayHealthLog,
      streaks: streaks,
      waterGoal: waterGoal,
    );
    if (dailyInsight != null) {
      insights.add(dailyInsight);
    }

    // 4. Reminder Effectiveness
    final reminders = await _db.getEnabledReminders(userId);
    final reminderInsight = _reminderAgent.analyzeReminderEffectiveness(
      reminders: reminders,
      totalRemindersSent: 0, // Would track this in production
      totalRemindersAcknowledged: 0,
    );
    if (reminderInsight != null) {
      insights.add(reminderInsight);
    }

    // 5. Goal Suggestions (if streak data available)
    if (streaks.isNotEmpty) {
      for (final streak in streaks) {
        final goalInsight = _goalAgent.suggestAdaptiveGoal(
          goalType: streak.streakType,
          currentValue: streak.currentStreak.toDouble(),
          currentGoal: streak.longestStreak.toDouble(),
          streak: streak.currentStreak,
          missedDays: 0, // Would calculate from logs
          difficulty: 'medium',
        );
        if (goalInsight != null) {
          insights.add(goalInsight);
        }
      }
    }

    // Prioritize and deduplicate insights
    return _prioritizeInsights(insights);
  }

  /// Prioritize insights and remove duplicates/conflicts
  List<AIInsightModel> _prioritizeInsights(List<AIInsightModel> insights) {
    if (insights.isEmpty) return [];

    // Sort by confidence (highest first)
    insights.sort((a, b) => b.confidence.compareTo(a.confidence));

    // Remove conflicting insights
    final filtered = <AIInsightModel>[];
    final seenTypes = <String>{};

    for (final insight in insights) {
      // Don't show multiple insights of the same type
      if (!seenTypes.contains(insight.insightType)) {
        filtered.add(insight);
        seenTypes.add(insight.insightType);
      }
    }

    // Return top 3 insights
    return filtered.take(3).toList();
  }

  /// Generate weekly summary
  Future<AIInsightModel?> generateWeeklySummary() async {
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));

    final weekWaterLogs = await _db.getWaterLogsByRange(userId, weekAgo, now);
    final weekHealthLogs = await _db.getHealthLogsByRange(userId, weekAgo, now);
    final user = await _db.getUser(userId);
    final waterGoal = user?.dailyWaterGoal ?? 2000;

    // Calculate averages
    final dailyWaterIntake = _calculateDailyWaterAverage(weekWaterLogs);
    final avgSleep = _calculateAverageSleep(weekHealthLogs);
    final totalExercise = _calculateTotalExercise(weekHealthLogs);
    final avgMood = _calculateAverageMood(weekHealthLogs);
    final waterGoalDays = _countWaterGoalAchievedDays(weekWaterLogs, waterGoal);

    final summary = _insightAgent.generateWeeklySummaryInsight(
      avgWaterIntake: dailyWaterIntake,
      avgSleepHours: avgSleep,
      totalExerciseMinutes: totalExercise,
      avgMoodScore: avgMood,
      waterGoalAchievedDays: waterGoalDays,
      totalDaysTracked: weekHealthLogs.length,
      waterGoal: waterGoal,
    );

    if (summary.isEmpty) return null;

    return AIInsightModel(
      userId: userId,
      insightType: 'insight',
      title: '📊 Your Weekly Wellness Report',
      message: summary,
      confidence: 90,
      createdAt: now,
    );
  }

  // Helper methods for calculations
  double _calculateDailyWaterAverage(List<WaterLogModel> logs) {
    if (logs.isEmpty) return 0;
    final grouped = <String, int>{};
    for (final log in logs) {
      final date = log.dateString;
      grouped[date] = (grouped[date] ?? 0) + log.amountMl;
    }
    if (grouped.isEmpty) return 0;
    return grouped.values.reduce((a, b) => a + b) / grouped.length;
  }

  double _calculateAverageSleep(List<HealthLogModel> logs) {
    final sleepLogs = logs.where((l) => l.sleepHours != null).toList();
    if (sleepLogs.isEmpty) return 0;
    return sleepLogs.fold<double>(0, (sum, l) => sum + l.sleepHours!) / sleepLogs.length;
  }

  int _calculateTotalExercise(List<HealthLogModel> logs) {
    return logs.fold<int>(0, (sum, l) => sum + (l.exerciseMinutes ?? 0));
  }

  double _calculateAverageMood(List<HealthLogModel> logs) {
    final moodLogs = logs.where((l) => l.moodScore != null).toList();
    if (moodLogs.isEmpty) return 0;
    return moodLogs.fold<double>(0, (sum, l) => sum + l.moodScore!) / moodLogs.length;
  }

  int _countWaterGoalAchievedDays(List<WaterLogModel> logs, int goal) {
    final dailyTotals = <String, int>{};
    for (final log in logs) {
      final date = log.dateString;
      dailyTotals[date] = (dailyTotals[date] ?? 0) + log.amountMl;
    }
    return dailyTotals.values.where((total) => total >= goal).length;
  }
}
