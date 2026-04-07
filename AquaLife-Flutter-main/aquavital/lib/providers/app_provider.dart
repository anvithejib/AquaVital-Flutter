import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/water_log_model.dart';
import '../models/health_log_model.dart';
import '../models/reminder_model.dart';
import '../models/streak_model.dart';
import '../models/ai_insight_model.dart';
import '../services/database_helper.dart';
import '../agents/agent_orchestrator.dart';

/// Main app provider - manages all app state
class AppProvider extends ChangeNotifier {
  final DatabaseHelper _db = DatabaseHelper.instance;
  
  UserModel? _currentUser;
  List<WaterLogModel> _todayWaterLogs = [];
  HealthLogModel? _todayHealthLog;
  List<AIInsightModel> _insights = [];
  List<StreakModel> _streaks = [];
  List<ReminderModel> _reminders = [];
  bool _isLoading = false;
  bool _isDarkMode = false;

  // Getters
  UserModel? get currentUser => _currentUser;
  List<WaterLogModel> get todayWaterLogs => _todayWaterLogs;
  HealthLogModel? get todayHealthLog => _todayHealthLog;
  List<AIInsightModel> get insights => _insights;
  List<StreakModel> get streaks => _streaks;
  List<ReminderModel> get reminders => _reminders;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _isDarkMode;

  int get todayWaterIntake => _todayWaterLogs.fold<int>(0, (sum, log) => sum + log.amountMl);
  int get todayWaterGoal => _currentUser?.dailyWaterGoal ?? 2000;
  double get waterProgress => todayWaterGoal > 0 ? (todayWaterIntake / todayWaterGoal) * 100 : 0;

  /// Initialize app and load user data
  Future<void> initialize() async {
    _setLoading(true);
    
    try {
      // Load or create user
      _currentUser = await _db.getFirstUser();
      if (_currentUser != null) {
        await _loadTodayData();
        await _loadInsights();
        await _loadStreaks();
        await _loadReminders();
      }
    } catch (e) {
      debugPrint('Error during initialization: $e');
      // If database fails (e.g., on Web), create a fake guest user for demonstration
      if (kIsWeb) {
        _currentUser = UserModel(
          id: 1,
          name: 'Guest User (Web)',
          dailyWaterGoal: 2000,
          createdAt: DateTime.now(),
        );
      }
    }
    
    _setLoading(false);
  }

  /// Load today's data
  Future<void> _loadTodayData() async {
    if (_currentUser == null || _currentUser!.id == null) return;
    
    try {
      final now = DateTime.now();
      final todayString = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

      _todayWaterLogs = await _db.getWaterLogsByDate(_currentUser!.id!, todayString);
      _todayHealthLog = await _db.getHealthLogByDate(_currentUser!.id!, todayString);

      notifyListeners();
    } catch (e) {
      debugPrint('Error loading today data: $e');
    }
  }

  /// Load insights
  Future<void> _loadInsights() async {
    if (_currentUser == null || _currentUser!.id == null) return;
    try {
      _insights = await _db.getInsights(_currentUser!.id!, limit: 10);
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading insights: $e');
    }
  }

  /// Load streaks
  Future<void> _loadStreaks() async {
    if (_currentUser == null || _currentUser!.id == null) return;
    try {
      _streaks = await _db.getAllStreaks(_currentUser!.id!);
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading streaks: $e');
    }
  }

  /// Load reminders
  Future<void> _loadReminders() async {
    if (_currentUser == null || _currentUser!.id == null) return;
    try {
      _reminders = await _db.getReminders(_currentUser!.id!);
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading reminders: $e');
    }
  }

  // ==================== USER METHODS ====================

  Future<void> createUser({
    required String name,
    String email = '',
    int dailyWaterGoal = 2000,
    bool isGuest = false,
  }) async {
    _setLoading(true);

    try {
      _currentUser = UserModel(
        name: name,
        email: email,
        dailyWaterGoal: dailyWaterGoal,
        isGuest: isGuest,
        createdAt: DateTime.now(),
      );

      // On web, mock database IDs
      if (kIsWeb) {
        _currentUser = _currentUser!.copyWith(id: 1);
        _setLoading(false);
        return;
      }

      final id = await _db.insertUser(_currentUser!);
      _currentUser = _currentUser!.copyWith(id: id);

      // Create default streaks
      for (final type in ['water', 'sleep', 'exercise', 'mood']) {
        await _db.insertStreak(StreakModel(
          userId: _currentUser!.id!,
          streakType: type,
          currentStreak: 0,
          longestStreak: 0,
          lastActiveDate: DateTime.now(),
          createdAt: DateTime.now(),
        ));
      }

      // Create default reminders
      await _db.insertReminder(ReminderModel(
        userId: _currentUser!.id!,
        title: '💧 Time to Hydrate!',
        description: 'Drink a glass of water to stay on track with your goal.',
        time: const TimeOfDay(hour: 10, minute: 0),
        reminderType: 'water',
        createdAt: DateTime.now(),
      ));

      await _db.insertReminder(ReminderModel(
        userId: _currentUser!.id!,
        title: '🌙 Evening Wellness Check',
        description: 'Log your sleep and mood for today.',
        time: const TimeOfDay(hour: 21, minute: 0),
        reminderType: 'health',
        createdAt: DateTime.now(),
      ));

      await _loadTodayData();
      await _loadStreaks();
      await _loadReminders();
    } catch (e) {
      debugPrint('Error creating user: $e');
      // On error (like web database fail), still ensure a guest user exists so dashboard opens
      if (_currentUser == null) {
        _currentUser = UserModel(
          id: 1,
          name: name,
          dailyWaterGoal: dailyWaterGoal,
          isGuest: isGuest,
          createdAt: DateTime.now(),
        );
      }
    }

    _setLoading(false);
  }

  Future<void> updateUserGoal(int newGoal) async {
    if (_currentUser == null || _currentUser!.id == null) return;
    try {
      _currentUser = _currentUser!.copyWith(dailyWaterGoal: newGoal);
      if (!kIsWeb) await _db.updateUser(_currentUser!);
      notifyListeners();
    } catch (e) {
       debugPrint('Error updating goal: $e');
    }
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  // ==================== WATER LOG METHODS ====================

  Future<void> addWaterLog(int amountMl, {String? note}) async {
    if (_currentUser == null || _currentUser!.id == null) return;
    
    try {
      final log = WaterLogModel(
        userId: _currentUser!.id!,
        amountMl: amountMl,
        timestamp: DateTime.now(),
        note: note,
      );

      if (!kIsWeb) {
        await _db.insertWaterLog(log);
        await _loadTodayData();
        await _updateStreak('water');
        await _runDailyAnalysis();
      } else {
        // Mock on web
        _todayWaterLogs.insert(0, log);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error adding water log: $e');
    }
  }

  Future<void> deleteWaterLog(int logId) async {
    try {
      if (!kIsWeb) {
        await _db.deleteWaterLog(logId);
        await _loadTodayData();
      } else {
        _todayWaterLogs.removeWhere((log) => log.id == logId);
        notifyListeners();
      }
    } catch (e) {
       debugPrint('Error deleting log: $e');
    }
  }

  // ==================== HEALTH LOG METHODS ====================

  Future<void> saveHealthLog({
    double? sleepHours,
    int? steps,
    int? exerciseMinutes,
    int? moodScore,
    double? weight,
    String? notes,
  }) async {
    if (_currentUser == null || _currentUser!.id == null) return;
    
    try {
      final now = DateTime.now();
      final dateStr = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

      final log = HealthLogModel(
        userId: _currentUser!.id!,
        date: now,
        sleepHours: sleepHours,
        steps: steps,
        exerciseMinutes: exerciseMinutes,
        moodScore: moodScore,
        weight: weight,
        notes: notes,
      );

      if (!kIsWeb) {
        final existing = await _db.getHealthLogByDate(_currentUser!.id!, dateStr);
        if (existing != null) {
          await _db.updateHealthLog(log.copyWith(id: existing.id));
        } else {
          await _db.insertHealthLog(log);
        }
        await _loadTodayData();
        if (sleepHours != null && sleepHours >= 6) await _updateStreak('sleep');
        if (exerciseMinutes != null && exerciseMinutes > 0) await _updateStreak('exercise');
        if (moodScore != null && moodScore >= 3) await _updateStreak('mood');
        await _runDailyAnalysis();
      } else {
        _todayHealthLog = log;
        notifyListeners();
      }
    } catch (e) {
       debugPrint('Error saving health log: $e');
    }
  }

  // ==================== STREAK METHODS ====================

  Future<void> _updateStreak(String streakType) async {
    if (_currentUser == null || _currentUser!.id == null || kIsWeb) return;
    
    try {
      final streak = await _db.getStreak(_currentUser!.id!, streakType);
      if (streak == null) return;

      final now = DateTime.now();
      final todayString = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
      final lastActiveString = '${streak.lastActiveDate.year}-${streak.lastActiveDate.month.toString().padLeft(2, '0')}-${streak.lastActiveDate.day.toString().padLeft(2, '0')}';

      int newCurrentStreak = streak.currentStreak;

      if (todayString != lastActiveString) {
        final diff = now.difference(streak.lastActiveDate).inDays;
        if (diff == 1) {
          newCurrentStreak = streak.currentStreak + 1;
        } else if (diff > 1) {
          newCurrentStreak = 1;
        }
      }

      final updatedStreak = streak.copyWith(
        currentStreak: newCurrentStreak,
        longestStreak: newCurrentStreak > streak.longestStreak ? newCurrentStreak : streak.longestStreak,
        lastActiveDate: now,
      );

      await _db.updateStreak(updatedStreak);
      await _loadStreaks();
    } catch (e) {
      debugPrint('Error updating streak: $e');
    }
  }

  // ==================== AI ANALYSIS ====================

  Future<void> _runDailyAnalysis() async {
    if (_currentUser == null || _currentUser!.id == null || kIsWeb) return;
    
    try {
      final orchestrator = AgentOrchestrator(userId: _currentUser!.id!);
      final newInsights = await orchestrator.runDailyAnalysis();
      for (final insight in newInsights) {
        await _db.insertInsight(insight);
      }
      await _loadInsights();
    } catch (e) {
      debugPrint('Error running analysis: $e');
    }
  }

  // ==================== UTILITY ====================

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void refresh() {
    _loadTodayData();
    _loadInsights();
    _loadStreaks();
    _loadReminders();
  }
}
