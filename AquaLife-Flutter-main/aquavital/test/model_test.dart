import 'package:flutter_test/flutter_test.dart';
import 'package:aquavital/models/time_of_day.dart';
import 'package:aquavital/models/water_log_model.dart';
import 'package:aquavital/models/health_log_model.dart';
import 'package:aquavital/models/user_model.dart';
import 'package:aquavital/models/reminder_model.dart';
import 'package:aquavital/models/ai_insight_model.dart';
import 'package:aquavital/models/streak_model.dart';
import 'package:aquavital/models/goal_model.dart';
import 'package:aquavital/models/weekly_summary_model.dart';

void main() {
  group('UserModel Tests', () {
    test('should create UserModel from map', () {
      final map = {
        'id': 1,
        'name': 'Test User',
        'email': 'test@example.com',
        'dailyWaterGoal': 2500,
        'isGuest': 0,
        'createdAt': '2024-01-01T10:00:00.000',
      };

      final user = UserModel.fromMap(map);

      expect(user.id, 1);
      expect(user.name, 'Test User');
      expect(user.email, 'test@example.com');
      expect(user.dailyWaterGoal, 2500);
      expect(user.isGuest, false);
    });

    test('should convert UserModel to map', () {
      final user = UserModel(
        id: 1,
        name: 'Test User',
        email: 'test@example.com',
        dailyWaterGoal: 2500,
        isGuest: false,
        createdAt: DateTime(2024, 1, 1, 10, 0, 0),
      );

      final map = user.toMap();

      expect(map['id'], 1);
      expect(map['name'], 'Test User');
      expect(map['dailyWaterGoal'], 2500);
    });

    test('should copyWith updated values', () {
      final user = UserModel(
        name: 'Test User',
        dailyWaterGoal: 2000,
        createdAt: DateTime.now(),
      );

      final updated = user.copyWith(dailyWaterGoal: 2500);

      expect(updated.dailyWaterGoal, 2500);
      expect(updated.name, 'Test User'); // Original preserved
    });
  });

  group('WaterLogModel Tests', () {
    test('should calculate date string correctly', () {
      final log = WaterLogModel(
        userId: 1,
        amountMl: 250,
        timestamp: DateTime(2024, 3, 15, 10, 30),
      );

      expect(log.dateString, '2024-03-15');
    });

    test('should extract hour of day', () {
      final log = WaterLogModel(
        userId: 1,
        amountMl: 250,
        timestamp: DateTime(2024, 3, 15, 14, 45),
      );

      expect(log.hourOfDay, 14);
    });

    test('should handle optional note', () {
      final logWithNote = WaterLogModel(
        userId: 1,
        amountMl: 250,
        timestamp: DateTime.now(),
        note: 'Morning glass',
      );

      final logWithoutNote = WaterLogModel(
        userId: 1,
        amountMl: 250,
        timestamp: DateTime.now(),
      );

      expect(logWithNote.note, 'Morning glass');
      expect(logWithoutNote.note, null);
    });
  });

  group('HealthLogModel Tests', () {
    test('should handle all optional fields', () {
      final log = HealthLogModel(
        userId: 1,
        date: DateTime.now(),
        sleepHours: 7.5,
        steps: 8000,
        exerciseMinutes: 30,
        moodScore: 4,
        weight: 70.5,
        notes: 'Feeling good',
      );

      expect(log.sleepHours, 7.5);
      expect(log.steps, 8000);
      expect(log.exerciseMinutes, 30);
      expect(log.moodScore, 4);
    });

    test('should create with minimal fields', () {
      final log = HealthLogModel(
        userId: 1,
        date: DateTime.now(),
      );

      expect(log.sleepHours, null);
      expect(log.moodScore, null);
    });
  });

  group('ReminderModel Tests', () {
    test('should create reminder with default values', () {
      final reminder = ReminderModel(
        userId: 1,
        title: 'Drink Water',
        description: 'Time to hydrate!',
        time: const TimeOfDay(hour: 10, minute: 0),
        createdAt: DateTime.now(),
      );

      expect(reminder.isEnabled, true);
      expect(reminder.reminderType, 'water');
      expect(reminder.activeDays, [1, 2, 3, 4, 5, 6, 7]);
    });

    test('should serialize and deserialize correctly', () {
      final reminder = ReminderModel(
        id: 1,
        userId: 1,
        title: 'Test Reminder',
        description: 'Test Description',
        time: const TimeOfDay(hour: 14, minute: 30),
        isEnabled: true,
        reminderType: 'health',
        activeDays: [1, 3, 5],
        createdAt: DateTime(2024, 1, 1),
      );

      final map = reminder.toMap();
      final restored = ReminderModel.fromMap(map);

      expect(restored.time.hour, 14);
      expect(restored.time.minute, 30);
      expect(restored.reminderType, 'health');
    });
  });

  group('AIInsightModel Tests', () {
    test('should create insight with confidence level', () {
      final insight = AIInsightModel(
        userId: 1,
        insightType: 'hydration',
        title: 'Test Insight',
        message: 'Test message',
        confidence: 85,
        createdAt: DateTime.now(),
      );

      expect(insight.confidence, 85);
      expect(insight.isRead, false);
    });
  });

  group('StreakModel Tests', () {
    test('should initialize with zero streaks', () {
      final streak = StreakModel(
        userId: 1,
        streakType: 'water',
        lastActiveDate: DateTime.now(),
        createdAt: DateTime.now(),
      );

      expect(streak.currentStreak, 0);
      expect(streak.longestStreak, 0);
    });

    test('should track streak updates', () {
      final streak = StreakModel(
        userId: 1,
        streakType: 'water',
        currentStreak: 5,
        longestStreak: 7,
        lastActiveDate: DateTime.now(),
        createdAt: DateTime.now(),
      );

      final updated = streak.copyWith(currentStreak: 6);

      expect(updated.currentStreak, 6);
      expect(updated.longestStreak, 7); // Preserved
    });
  });

  group('GoalModel Tests', () {
    test('should create goal with date range', () {
      final goal = GoalModel(
        userId: 1,
        goalType: 'water',
        targetValue: 2500,
        unit: 'ml',
        startDate: DateTime(2024, 1, 1),
        endDate: DateTime(2024, 1, 31),
        createdAt: DateTime.now(),
      );

      expect(goal.isCompleted, false);
      expect(goal.targetValue, 2500);
    });
  });

  group('WeeklySummaryModel Tests', () {
    test('should store weekly averages', () {
      final summary = WeeklySummaryModel(
        userId: 1,
        weekStartDate: DateTime(2024, 1, 1),
        weekEndDate: DateTime(2024, 1, 7),
        avgWaterIntake: 1800.5,
        avgSleepHours: 7.2,
        totalExerciseMinutes: 150,
        avgMoodScore: 3.8,
        waterGoalAchievedDays: 5,
        totalDaysTracked: 7,
        summary: 'Good week overall',
        createdAt: DateTime.now(),
      );

      expect(summary.avgWaterIntake, 1800.5);
      expect(summary.waterGoalAchievedDays, 5);
    });
  });
}
