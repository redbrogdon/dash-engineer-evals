import 'package:flutter/foundation.dart';

import '../models/habit.dart';
import '../repositories/habit_repository.dart';

class HabitListViewModel extends ChangeNotifier {
  HabitListViewModel({required HabitRepository repository})
      : _repository = repository;

  final HabitRepository _repository;

  List<Habit> _allHabits = const <Habit>[];
  HabitCategory? _selectedCategory;
  bool _isLoading = false;
  String? _errorMessage;

  List<Habit> get allHabits => _allHabits;

  HabitCategory? get selectedCategory => _selectedCategory;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  List<Habit> get filteredHabits {
    final category = _selectedCategory;
    if (category == null) {
      return _allHabits;
    }
    return _allHabits
        .where((Habit h) => h.category == category)
        .toList(growable: false);
  }

  int get completedFilteredCount =>
      filteredHabits.where((Habit h) => h.completedToday).length;

  double get completionRate {
    if (_allHabits.isEmpty) {
      return 0.0;
    }
    return completedFilteredCount / _allHabits.length;
  }

  Habit? findById(String habitId) {
    for (final habit in _allHabits) {
      if (habit.id == habitId) {
        return habit;
      }
    }
    return null;
  }

  Future<void> loadHabits() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _allHabits = await _repository.fetchHabits();
    } catch (err) {
      _errorMessage = err.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectCategory(HabitCategory? category) {
    if (_selectedCategory == category) {
      return;
    }
    _selectedCategory = category;
    notifyListeners();
  }

  Future<void> toggleHabit(String habitId) async {
    final updated = await _repository.toggleCompleted(habitId);
    _allHabits = _allHabits
        .map((Habit h) => h.id == habitId ? updated : h)
        .toList(growable: false);
    notifyListeners();
  }
}
