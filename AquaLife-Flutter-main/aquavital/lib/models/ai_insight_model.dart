/// AI Insight model for storing wellness suggestions
class AIInsightModel {
  final int? id;
  final int userId;
  final String insightType; // hydration, wellness, reminder, goal
  final String title;
  final String message;
  final int confidence; // 1-100
  final bool isRead;
  final DateTime createdAt;

  AIInsightModel({
    this.id,
    required this.userId,
    required this.insightType,
    required this.title,
    required this.message,
    this.confidence = 50,
    this.isRead = false,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'insightType': insightType,
      'title': title,
      'message': message,
      'confidence': confidence,
      'isRead': isRead ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory AIInsightModel.fromMap(Map<String, dynamic> map) {
    return AIInsightModel(
      id: map['id'],
      userId: map['userId'],
      insightType: map['insightType'],
      title: map['title'],
      message: map['message'],
      confidence: map['confidence'],
      isRead: map['isRead'] == 1,
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  AIInsightModel copyWith({
    int? id,
    int? userId,
    String? insightType,
    String? title,
    String? message,
    int? confidence,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return AIInsightModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      insightType: insightType ?? this.insightType,
      title: title ?? this.title,
      message: message ?? this.message,
      confidence: confidence ?? this.confidence,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
