/// Weekly Summary model
class WeeklySummaryModel {
  final int? id;
  final int userId;
  final DateTime weekStartDate;
  final DateTime weekEndDate;
  final double avgWaterIntake; // ml per day
  final double avgSleepHours;
  final int totalExerciseMinutes;
  final double avgMoodScore;
  final int waterGoalAchievedDays; // days where goal was met
  final int totalDaysTracked;
  final String summary; // generated text summary
  final DateTime createdAt;

  WeeklySummaryModel({
    this.id,
    required this.userId,
    required this.weekStartDate,
    required this.weekEndDate,
    this.avgWaterIntake = 0,
    this.avgSleepHours = 0,
    this.totalExerciseMinutes = 0,
    this.avgMoodScore = 0,
    this.waterGoalAchievedDays = 0,
    this.totalDaysTracked = 0,
    required this.summary,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'weekStartDate': weekStartDate.toIso8601String(),
      'weekEndDate': weekEndDate.toIso8601String(),
      'avgWaterIntake': avgWaterIntake,
      'avgSleepHours': avgSleepHours,
      'totalExerciseMinutes': totalExerciseMinutes,
      'avgMoodScore': avgMoodScore,
      'waterGoalAchievedDays': waterGoalAchievedDays,
      'totalDaysTracked': totalDaysTracked,
      'summary': summary,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory WeeklySummaryModel.fromMap(Map<String, dynamic> map) {
    return WeeklySummaryModel(
      id: map['id'],
      userId: map['userId'],
      weekStartDate: DateTime.parse(map['weekStartDate']),
      weekEndDate: DateTime.parse(map['weekEndDate']),
      avgWaterIntake: map['avgWaterIntake'].toDouble(),
      avgSleepHours: map['avgSleepHours'].toDouble(),
      totalExerciseMinutes: map['totalExerciseMinutes'],
      avgMoodScore: map['avgMoodScore'].toDouble(),
      waterGoalAchievedDays: map['waterGoalAchievedDays'],
      totalDaysTracked: map['totalDaysTracked'],
      summary: map['summary'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  WeeklySummaryModel copyWith({
    int? id,
    int? userId,
    DateTime? weekStartDate,
    DateTime? weekEndDate,
    double? avgWaterIntake,
    double? avgSleepHours,
    int? totalExerciseMinutes,
    double? avgMoodScore,
    int? waterGoalAchievedDays,
    int? totalDaysTracked,
    String? summary,
    DateTime? createdAt,
  }) {
    return WeeklySummaryModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      weekStartDate: weekStartDate ?? this.weekStartDate,
      weekEndDate: weekEndDate ?? this.weekEndDate,
      avgWaterIntake: avgWaterIntake ?? this.avgWaterIntake,
      avgSleepHours: avgSleepHours ?? this.avgSleepHours,
      totalExerciseMinutes: totalExerciseMinutes ?? this.totalExerciseMinutes,
      avgMoodScore: avgMoodScore ?? this.avgMoodScore,
      waterGoalAchievedDays: waterGoalAchievedDays ?? this.waterGoalAchievedDays,
      totalDaysTracked: totalDaysTracked ?? this.totalDaysTracked,
      summary: summary ?? this.summary,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
