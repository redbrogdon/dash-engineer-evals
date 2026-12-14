import 'package:flutter/foundation.dart';

enum HabitCategory {
  health('Health'),
  focus('Focus'),
  learning('Learning');

  const HabitCategory(this.label);

  final String label;
}

@immutable
class Habit {
  const Habit({
    required this.id,
    required this.title,
    required this.category,
    required this.streakDays,
    this.completedToday = false,
  });

  final String id;
  final String title;
  final HabitCategory category;
  final int streakDays;
  final bool completedToday;

  Habit copyWith({
    String? id,
    String? title,
    HabitCategory? category,
    int? streakDays,
    bool? completedToday,
  }) {
    return Habit(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      streakDays: streakDays ?? this.streakDays,
      completedToday: completedToday ?? this.completedToday,
    );
  }
}
