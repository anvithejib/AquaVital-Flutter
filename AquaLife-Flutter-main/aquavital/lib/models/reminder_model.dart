import 'package:flutter/material.dart';

/// Reminder model for scheduling notifications
class ReminderModel {
  final int? id;
  final int userId;
  final String title;
  final String description;
  final TimeOfDay time;
  final bool isEnabled;
  final String reminderType; // water, health, wellness
  final List<int> activeDays; // [1,2,3,4,5,6,7] where 1=Monday, 7=Sunday
  final DateTime createdAt;

  ReminderModel({
    this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.time,
    this.isEnabled = true,
    this.reminderType = 'water',
    this.activeDays = const [1, 2, 3, 4, 5, 6, 7],
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'hour': time.hour,
      'minute': time.minute,
      'isEnabled': isEnabled ? 1 : 0,
      'reminderType': reminderType,
      'activeDays': activeDays.join(','),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ReminderModel.fromMap(Map<String, dynamic> map) {
    return ReminderModel(
      id: map['id'],
      userId: map['userId'],
      title: map['title'],
      description: map['description'],
      time: TimeOfDay(hour: map['hour'], minute: map['minute']),
      isEnabled: map['isEnabled'] == 1,
      reminderType: map['reminderType'],
      activeDays: (map['activeDays'] as String).split(',').map(int.parse).toList(),
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  ReminderModel copyWith({
    int? id,
    int? userId,
    String? title,
    String? description,
    TimeOfDay? time,
    bool? isEnabled,
    String? reminderType,
    List<int>? activeDays,
    DateTime? createdAt,
  }) {
    return ReminderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      time: time ?? this.time,
      isEnabled: isEnabled ?? this.isEnabled,
      reminderType: reminderType ?? this.reminderType,
      activeDays: activeDays ?? this.activeDays,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
