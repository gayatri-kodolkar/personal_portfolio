import 'package:flutter/material.dart';

class SkillModel {
  final String name;
  final String level;
  final IconData icon;
  final Color color;

  const SkillModel({
    required this.name,
    required this.level,
    required this.icon,
    required this.color,
  });

  /// ===============================
  /// FROM MAP (for constants/API)
  /// ===============================
  factory SkillModel.fromMap(Map<String, dynamic> map) {
    return SkillModel(
      name: map['name'] ?? '',
      level: map['level'] ?? '',
      icon: map['icon'] ?? Icons.code,
      color: map['color'] ?? Colors.blue,
    );
  }

  /// ===============================
  /// TO MAP (future use)
  /// ===============================
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'level': level,
      'icon': icon,
      'color': color,
    };
  }

  /// ===============================
  /// COPY WITH (immutability)
  /// ===============================
  SkillModel copyWith({
    String? name,
    String? level,
    IconData? icon,
    Color? color,
  }) {
    return SkillModel(
      name: name ?? this.name,
      level: level ?? this.level,
      icon: icon ?? this.icon,
      color: color ?? this.color,
    );
  }

  /// ===============================
  /// EQUALITY
  /// ===============================
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SkillModel &&
        other.name == name &&
        other.level == level &&
        other.icon == icon &&
        other.color == color;
  }

  @override
  int get hashCode {
    return name.hashCode ^
    level.hashCode ^
    icon.hashCode ^
    color.hashCode;
  }

  @override
  String toString() {
    return 'SkillModel(name: $name, level: $level)';
  }
}