/// Water Log model for tracking water intake
class WaterLogModel {
  final int? id;
  final int userId;
  final int amountMl; // amount in milliliters
  final DateTime timestamp;
  final String? note; // optional note

  WaterLogModel({
    this.id,
    required this.userId,
    required this.amountMl,
    required this.timestamp,
    this.note,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'amountMl': amountMl,
      'timestamp': timestamp.toIso8601String(),
      'note': note,
    };
  }

  factory WaterLogModel.fromMap(Map<String, dynamic> map) {
    return WaterLogModel(
      id: map['id'],
      userId: map['userId'],
      amountMl: map['amountMl'],
      timestamp: DateTime.parse(map['timestamp']),
      note: map['note'],
    );
  }

  WaterLogModel copyWith({
    int? id,
    int? userId,
    int? amountMl,
    DateTime? timestamp,
    String? note,
  }) {
    return WaterLogModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      amountMl: amountMl ?? this.amountMl,
      timestamp: timestamp ?? this.timestamp,
      note: note ?? this.note,
    );
  }

  /// Get date string for grouping
  String get dateString {
    return '${timestamp.year}-${timestamp.month.toString().padLeft(2, '0')}-${timestamp.day.toString().padLeft(2, '0')}';
  }

  /// Get hour of day
  int get hourOfDay => timestamp.hour;
}
