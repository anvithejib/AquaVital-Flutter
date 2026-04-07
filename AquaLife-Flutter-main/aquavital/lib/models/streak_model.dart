/// Streak model for tracking habit consistency
class StreakModel {
  final int? id;
  final int userId;
  final String streakType; // water, sleep, exercise, mood
  final int currentStreak; // consecutive days
  final int longestStreak;
  final DateTime lastActiveDate;
  final DateTime createdAt;

  StreakModel({
    this.id,
    required this.userId,
    required this.streakType,
    this.currentStreak = 0,
    this.longestStreak = 0,
    required this.lastActiveDate,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'streakType': streakType,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'lastActiveDate': lastActiveDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory StreakModel.fromMap(Map<String, dynamic> map) {
    return StreakModel(
      id: map['id'],
      userId: map['userId'],
      streakType: map['streakType'],
      currentStreak: map['currentStreak'],
      longestStreak: map['longestStreak'],
      lastActiveDate: DateTime.parse(map['lastActiveDate']),
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  StreakModel copyWith({
    int? id,
    int? userId,
    String? streakType,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastActiveDate,
    DateTime? createdAt,
  }) {
    return StreakModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      streakType: streakType ?? this.streakType,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
