import 'package:flutter_test/flutter_test.dart';
import 'package:habit_pulse/models/habit.dart';
import 'package:habit_pulse/repositories/habit_repository.dart';
import 'package:habit_pulse/view_models/habit_list_view_model.dart';

void main() {
  group('HabitListViewModel', () {
    test('loads habits and filters by category', () async {
      final vm = HabitListViewModel(repository: InMemoryHabitRepository());
      addTearDown(vm.dispose);

      await vm.loadHabits();
      expect(vm.allHabits, hasLength(4));
      expect(vm.completionRate, 0.5);

      vm.selectCategory(HabitCategory.focus);
      expect(vm.filteredHabits, hasLength(1));
      expect(vm.filteredHabits.single.title, 'Deep Work Block');
    });

    test('toggles completion state and updates streak', () async {
      final vm = HabitListViewModel(repository: InMemoryHabitRepository());
      addTearDown(vm.dispose);

      await vm.loadHabits();
      await vm.toggleHabit('h2');

      final updated = vm.findById('h2');
      expect(updated, isNotNull);
      expect(updated!.completedToday, isTrue);
      expect(updated.streakDays, 4);
    });
  });
}
