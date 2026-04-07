import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_model.dart';
import '../models/water_log_model.dart';
import '../models/health_log_model.dart';
import '../models/reminder_model.dart';
import '../models/goal_model.dart';
import '../models/streak_model.dart';
import '../models/ai_insight_model.dart';
import '../models/weekly_summary_model.dart';

/// Database helper for offline-first local storage
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('aquavital.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';
    const realType = 'REAL NOT NULL';

    // Users table
    await db.execute('''
      CREATE TABLE users (
        id $idType,
        name $textType,
        email TEXT DEFAULT '',
        dailyWaterGoal $intType DEFAULT 2000,
        isGuest $intType DEFAULT 0,
        createdAt $textType
      )
    ''');

    // Water logs table
    await db.execute('''
      CREATE TABLE water_logs (
        id $idType,
        userId $intType,
        amountMl $intType,
        timestamp $textType,
        note TEXT,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Health logs table
    await db.execute('''
      CREATE TABLE health_logs (
        id $idType,
        userId $intType,
        date $textType,
        sleepHours REAL,
        steps INTEGER,
        exerciseMinutes INTEGER,
        moodScore INTEGER,
        weight REAL,
        notes TEXT,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Reminders table
    await db.execute('''
      CREATE TABLE reminders (
        id $idType,
        userId $intType,
        title $textType,
        description $textType,
        hour $intType,
        minute $intType,
        isEnabled $intType DEFAULT 1,
        reminderType $textType DEFAULT 'water',
        activeDays TEXT DEFAULT '1,2,3,4,5,6,7',
        createdAt $textType,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Goals table
    await db.execute('''
      CREATE TABLE goals (
        id $idType,
        userId $intType,
        goalType $textType,
        targetValue $realType,
        unit $textType,
        startDate $textType,
        endDate $textType,
        isCompleted $intType DEFAULT 0,
        createdAt $textType,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Streaks table
    await db.execute('''
      CREATE TABLE streaks (
        id $idType,
        userId $intType,
        streakType $textType,
        currentStreak $intType DEFAULT 0,
        longestStreak $intType DEFAULT 0,
        lastActiveDate $textType,
        createdAt $textType,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // AI Insights table
    await db.execute('''
      CREATE TABLE ai_insights (
        id $idType,
        userId $intType,
        insightType $textType,
        title $textType,
        message $textType,
        confidence $intType DEFAULT 50,
        isRead $intType DEFAULT 0,
        createdAt $textType,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Weekly Summaries table
    await db.execute('''
      CREATE TABLE weekly_summaries (
        id $idType,
        userId $intType,
        weekStartDate $textType,
        weekEndDate $textType,
        avgWaterIntake $realType DEFAULT 0,
        avgSleepHours $realType DEFAULT 0,
        totalExerciseMinutes $intType DEFAULT 0,
        avgMoodScore $realType DEFAULT 0,
        waterGoalAchievedDays $intType DEFAULT 0,
        totalDaysTracked $intType DEFAULT 0,
        summary $textType,
        createdAt $textType,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Create indexes for better query performance
    await db.execute('CREATE INDEX idx_water_logs_user_date ON water_logs(userId, timestamp)');
    await db.execute('CREATE INDEX idx_health_logs_user_date ON health_logs(userId, date)');
    await db.execute('CREATE INDEX idx_insights_user_date ON ai_insights(userId, createdAt)');
  }

  // ==================== USER CRUD ====================

  Future<int> insertUser(UserModel user) async {
    final db = await instance.database;
    return await db.insert('users', user.toMap());
  }

  Future<UserModel?> getUser(int id) async {
    final db = await instance.database;
    final maps = await db.query('users', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  Future<UserModel?> getFirstUser() async {
    final db = await instance.database;
    final maps = await db.query('users', limit: 1);
    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  Future<List<UserModel>> getAllUsers() async {
    final db = await instance.database;
    final result = await db.query('users', orderBy: 'createdAt DESC');
    return result.map((json) => UserModel.fromMap(json)).toList();
  }

  Future<int> updateUser(UserModel user) async {
    final db = await instance.database;
    return db.update('users', user.toMap(), where: 'id = ?', whereArgs: [user.id]);
  }

  Future<int> deleteUser(int id) async {
    final db = await instance.database;
    return await db.delete('users', where: 'id = ?', whereArgs: [id]);
  }

  // ==================== WATER LOG CRUD ====================

  Future<int> insertWaterLog(WaterLogModel log) async {
    final db = await instance.database;
    return await db.insert('water_logs', log.toMap());
  }

  Future<List<WaterLogModel>> getWaterLogsByDate(int userId, String dateString) async {
    final db = await instance.database;
    final result = await db.query(
      'water_logs',
      where: 'userId = ? AND timestamp LIKE ?',
      whereArgs: [userId, '$dateString%'],
      orderBy: 'timestamp DESC',
    );
    return result.map((json) => WaterLogModel.fromMap(json)).toList();
  }

  Future<List<WaterLogModel>> getWaterLogsByRange(int userId, DateTime start, DateTime end) async {
    final db = await instance.database;
    final result = await db.query(
      'water_logs',
      where: 'userId = ? AND timestamp BETWEEN ? AND ?',
      whereArgs: [userId, start.toIso8601String(), end.toIso8601String()],
      orderBy: 'timestamp ASC',
    );
    return result.map((json) => WaterLogModel.fromMap(json)).toList();
  }

  Future<int> getTotalWaterForDay(int userId, String dateString) async {
    final db = await instance.database;
    final result = await db.rawQuery(
      'SELECT SUM(amountMl) as total FROM water_logs WHERE userId = ? AND timestamp LIKE ?',
      [userId, '$dateString%'],
    );
    return (result.first['total'] as num?)?.toInt() ?? 0;
  }

  Future<int> updateWaterLog(WaterLogModel log) async {
    final db = await instance.database;
    return db.update('water_logs', log.toMap(), where: 'id = ?', whereArgs: [log.id]);
  }

  Future<int> deleteWaterLog(int id) async {
    final db = await instance.database;
    return await db.delete('water_logs', where: 'id = ?', whereArgs: [id]);
  }

  // ==================== HEALTH LOG CRUD ====================

  Future<int> insertHealthLog(HealthLogModel log) async {
    final db = await instance.database;
    return await db.insert('health_logs', log.toMap());
  }

  Future<HealthLogModel?> getHealthLogByDate(int userId, String dateString) async {
    final db = await instance.database;
    final maps = await db.query(
      'health_logs',
      where: 'userId = ? AND date LIKE ?',
      whereArgs: [userId, '$dateString%'],
      limit: 1,
    );
    if (maps.isNotEmpty) {
      return HealthLogModel.fromMap(maps.first);
    }
    return null;
  }

  Future<List<HealthLogModel>> getHealthLogsByRange(int userId, DateTime start, DateTime end) async {
    final db = await instance.database;
    final result = await db.query(
      'health_logs',
      where: 'userId = ? AND date BETWEEN ? AND ?',
      whereArgs: [userId, start.toIso8601String(), end.toIso8601String()],
      orderBy: 'date ASC',
    );
    return result.map((json) => HealthLogModel.fromMap(json)).toList();
  }

  Future<int> updateHealthLog(HealthLogModel log) async {
    final db = await instance.database;
    return db.update('health_logs', log.toMap(), where: 'id = ?', whereArgs: [log.id]);
  }

  Future<int> deleteHealthLog(int id) async {
    final db = await instance.database;
    return await db.delete('health_logs', where: 'id = ?', whereArgs: [id]);
  }

  // ==================== REMINDER CRUD ====================

  Future<int> insertReminder(ReminderModel reminder) async {
    final db = await instance.database;
    return await db.insert('reminders', reminder.toMap());
  }

  Future<List<ReminderModel>> getReminders(int userId) async {
    final db = await instance.database;
    final result = await db.query(
      'reminders',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'hour ASC, minute ASC',
    );
    return result.map((json) => ReminderModel.fromMap(json)).toList();
  }

  Future<List<ReminderModel>> getEnabledReminders(int userId) async {
    final db = await instance.database;
    final result = await db.query(
      'reminders',
      where: 'userId = ? AND isEnabled = 1',
      whereArgs: [userId],
      orderBy: 'hour ASC, minute ASC',
    );
    return result.map((json) => ReminderModel.fromMap(json)).toList();
  }

  Future<int> updateReminder(ReminderModel reminder) async {
    final db = await instance.database;
    return db.update('reminders', reminder.toMap(), where: 'id = ?', whereArgs: [reminder.id]);
  }

  Future<int> deleteReminder(int id) async {
    final db = await instance.database;
    return await db.delete('reminders', where: 'id = ?', whereArgs: [id]);
  }

  // ==================== GOAL CRUD ====================

  Future<int> insertGoal(GoalModel goal) async {
    final db = await instance.database;
    return await db.insert('goals', goal.toMap());
  }

  Future<List<GoalModel>> getGoals(int userId) async {
    final db = await instance.database;
    final result = await db.query(
      'goals',
      where: 'userId = ? AND isCompleted = 0',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );
    return result.map((json) => GoalModel.fromMap(json)).toList();
  }

  Future<int> updateGoal(GoalModel goal) async {
    final db = await instance.database;
    return db.update('goals', goal.toMap(), where: 'id = ?', whereArgs: [goal.id]);
  }

  Future<int> deleteGoal(int id) async {
    final db = await instance.database;
    return await db.delete('goals', where: 'id = ?', whereArgs: [id]);
  }

  // ==================== STREAK CRUD ====================

  Future<int> insertStreak(StreakModel streak) async {
    final db = await instance.database;
    return await db.insert('streaks', streak.toMap());
  }

  Future<StreakModel?> getStreak(int userId, String streakType) async {
    final db = await instance.database;
    final maps = await db.query(
      'streaks',
      where: 'userId = ? AND streakType = ?',
      whereArgs: [userId, streakType],
      limit: 1,
    );
    if (maps.isNotEmpty) {
      return StreakModel.fromMap(maps.first);
    }
    return null;
  }

  Future<List<StreakModel>> getAllStreaks(int userId) async {
    final db = await instance.database;
    final result = await db.query(
      'streaks',
      where: 'userId = ?',
      whereArgs: [userId],
    );
    return result.map((json) => StreakModel.fromMap(json)).toList();
  }

  Future<int> updateStreak(StreakModel streak) async {
    final db = await instance.database;
    return db.update('streaks', streak.toMap(), where: 'id = ?', whereArgs: [streak.id]);
  }

  // ==================== AI INSIGHT CRUD ====================

  Future<int> insertInsight(AIInsightModel insight) async {
    final db = await instance.database;
    return await db.insert('ai_insights', insight.toMap());
  }

  Future<List<AIInsightModel>> getInsights(int userId, {int limit = 20}) async {
    final db = await instance.database;
    final result = await db.query(
      'ai_insights',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
      limit: limit,
    );
    return result.map((json) => AIInsightModel.fromMap(json)).toList();
  }

  Future<List<AIInsightModel>> getUnreadInsights(int userId) async {
    final db = await instance.database;
    final result = await db.query(
      'ai_insights',
      where: 'userId = ? AND isRead = 0',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );
    return result.map((json) => AIInsightModel.fromMap(json)).toList();
  }

  Future<int> markInsightRead(int id) async {
    final db = await instance.database;
    return await db.update(
      'ai_insights',
      {'isRead': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteInsight(int id) async {
    final db = await instance.database;
    return await db.delete('ai_insights', where: 'id = ?', whereArgs: [id]);
  }

  // ==================== WEEKLY SUMMARY CRUD ====================

  Future<int> insertWeeklySummary(WeeklySummaryModel summary) async {
    final db = await instance.database;
    return await db.insert('weekly_summaries', summary.toMap());
  }

  Future<List<WeeklySummaryModel>> getWeeklySummaries(int userId) async {
    final db = await instance.database;
    final result = await db.query(
      'weekly_summaries',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );
    return result.map((json) => WeeklySummaryModel.fromMap(json)).toList();
  }

  Future<WeeklySummaryModel?> getLatestWeeklySummary(int userId) async {
    final db = await instance.database;
    final maps = await db.query(
      'weekly_summaries',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
      limit: 1,
    );
    if (maps.isNotEmpty) {
      return WeeklySummaryModel.fromMap(maps.first);
    }
    return null;
  }

  // ==================== UTILITY METHODS ====================

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }

  Future<void> deleteAllData() async {
    final db = await instance.database;
    await db.delete('weekly_summaries');
    await db.delete('ai_insights');
    await db.delete('streaks');
    await db.delete('goals');
    await db.delete('reminders');
    await db.delete('health_logs');
    await db.delete('water_logs');
    await db.delete('users');
  }
}
