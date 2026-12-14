import '../models/habit.dart';

abstract interface class HabitRepository {
  Future<List<Habit>> fetchHabits();
  Future<Habit> toggleCompleted(String habitId);
  Future<Habit> addHabit({
    required String title,
    required HabitCategory category,
  });
}

class InMemoryHabitRepository implements HabitRepository {
  InMemoryHabitRepository({List<Habit>? seed})
      : _habits = List<Habit>.of(seed ?? _defaultHabits);

  static const List<Habit> _defaultHabits = <Habit>[
    Habit(
      id: 'h1',
      title: 'Morning Walk',
      category: HabitCategory.health,
      streakDays: 5,
      completedToday: true,
    ),
    Habit(
      id: 'h2',
      title: 'Drink 2L Water',
      category: HabitCategory.health,
      streakDays: 3,
      completedToday: false,
    ),
    Habit(
      id: 'h3',
      title: 'Deep Work Block',
      category: HabitCategory.focus,
      streakDays: 7,
      completedToday: true,
    ),
    Habit(
      id: 'h4',
      title: 'Read 20 Pages',
      category: HabitCategory.learning,
      streakDays: 2,
      completedToday: false,
    ),
  ];

  final List<Habit> _habits;
  int _nextId = 100;

  @override
  Future<List<Habit>> fetchHabits() async {
    return List<Habit>.unmodifiable(_habits);
  }

  @override
  Future<Habit> toggleCompleted(String habitId) async {
    final index = _habits.indexWhere((Habit h) => h.id == habitId);
    if (index == -1) {
      throw StateError('Habit not found: $habitId');
    }
    final current = _habits[index];
    final nextCompleted = !current.completedToday;
    final nextStreak = nextCompleted
        ? current.streakDays + 1
        : (current.streakDays > 0 ? current.streakDays - 1 : 0);
    final updated = current.copyWith(
      completedToday: nextCompleted,
      streakDays: nextStreak,
    );
    _habits[index] = updated;
    return updated;
  }

  @override
  Future<Habit> addHabit({
    required String title,
    required HabitCategory category,
  }) async {
    final habit = Habit(
      id: 'h${_nextId++}',
      title: title.trim(),
      category: category,
      streakDays: 0,
      completedToday: false,
    );
    _habits.add(habit);
    return habit;
  }
}
