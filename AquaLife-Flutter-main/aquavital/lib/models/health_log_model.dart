/// Health Log model for tracking sleep, exercise, mood, and weight
class HealthLogModel {
  final int? id;
  final int userId;
  final DateTime date;
  final double? sleepHours; // hours of sleep
  final int? steps; // step count
  final int? exerciseMinutes; // exercise duration in minutes
  final int? moodScore; // 1-5 scale
  final double? weight; // in kg
  final String? notes; // optional notes

  HealthLogModel({
    this.id,
    required this.userId,
    required this.date,
    this.sleepHours,
    this.steps,
    this.exerciseMinutes,
    this.moodScore,
    this.weight,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'date': date.toIso8601String(),
      'sleepHours': sleepHours,
      'steps': steps,
      'exerciseMinutes': exerciseMinutes,
      'moodScore': moodScore,
      'weight': weight,
      'notes': notes,
    };
  }

  factory HealthLogModel.fromMap(Map<String, dynamic> map) {
    return HealthLogModel(
      id: map['id'],
      userId: map['userId'],
      date: DateTime.parse(map['date']),
      sleepHours: map['sleepHours']?.toDouble(),
      steps: map['steps'],
      exerciseMinutes: map['exerciseMinutes'],
      moodScore: map['moodScore'],
      weight: map['weight']?.toDouble(),
      notes: map['notes'],
    );
  }

  HealthLogModel copyWith({
    int? id,
    int? userId,
    DateTime? date,
    double? sleepHours,
    int? steps,
    int? exerciseMinutes,
    int? moodScore,
    double? weight,
    String? notes,
  }) {
    return HealthLogModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      sleepHours: sleepHours ?? this.sleepHours,
      steps: steps ?? this.steps,
      exerciseMinutes: exerciseMinutes ?? this.exerciseMinutes,
      moodScore: moodScore ?? this.moodScore,
      weight: weight ?? this.weight,
      notes: notes ?? this.notes,
    );
  }

  /// Get date string for grouping
  String get dateString {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
