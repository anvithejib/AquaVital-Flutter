/// User model for storing user profile data
class UserModel {
  final int? id;
  final String name;
  final String email;
  final int dailyWaterGoal; // in ml
  final bool isGuest;
  final DateTime createdAt;

  UserModel({
    this.id,
    required this.name,
    this.email = '',
    this.dailyWaterGoal = 2000,
    this.isGuest = false,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'dailyWaterGoal': dailyWaterGoal,
      'isGuest': isGuest ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      email: map['email'] ?? '',
      dailyWaterGoal: map['dailyWaterGoal'] ?? 2000,
      isGuest: map['isGuest'] == 1,
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  UserModel copyWith({
    int? id,
    String? name,
    String? email,
    int? dailyWaterGoal,
    bool? isGuest,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      dailyWaterGoal: dailyWaterGoal ?? this.dailyWaterGoal,
      isGuest: isGuest ?? this.isGuest,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
