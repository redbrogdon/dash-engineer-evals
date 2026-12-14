import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../models/habit.dart';
import '../view_models/habit_list_view_model.dart';
import '../widgets/empty_habits_view.dart';
import '../widgets/habit_tile.dart';

class HabitListScreen extends StatelessWidget {
  const HabitListScreen({
    required this.viewModel,
    super.key,
  });

  final HabitListViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Habit Pulse'),
        actions: <Widget>[
          IconButton(
            key: const Key('stats_button'),
            tooltip: 'View completion stats',
            icon: const Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.of(context).pushNamed(HabitPulseRoutes.stats);
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (BuildContext context, Widget? child) {
          if (viewModel.isLoading && viewModel.allHabits.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (viewModel.errorMessage != null) {
            return EmptyHabitsView(
              message: 'Unable to load habits: ${viewModel.errorMessage}',
            );
          }

          final habits = viewModel.filteredHabits;
          final pct = (viewModel.completionRate * 100).round();

          return Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      'Completion: $pct%',
                      key: const Key('completion_summary'),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      '${viewModel.completedFilteredCount}/${habits.length} done',
                      key: const Key('completion_fraction'),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              _CategoryFilterBar(
                selected: viewModel.selectedCategory,
                onSelected: viewModel.selectCategory,
              ),
              Expanded(
                child: habits.isEmpty
                    ? const EmptyHabitsView(
                        message: 'No habits match this category.',
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: habits.length,
                        itemBuilder: (BuildContext context, int index) {
                          final habit = habits[index];
                          return HabitTile(
                            habit: habit,
                            onToggle: () => viewModel.toggleHabit(habit.id),
                            onTap: () {
                              Navigator.of(context).pushNamed(
                                HabitPulseRoutes.detail,
                                arguments: habit.id,
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CategoryFilterBar extends StatelessWidget {
  const _CategoryFilterBar({
    required this.selected,
    required this.onSelected,
  });

  final HabitCategory? selected;
  final ValueChanged<HabitCategory?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: <Widget>[
          ChoiceChip(
            key: const Key('filter_all'),
            label: const Text('All'),
            selected: selected == null,
            onSelected: (_) => onSelected(null),
          ),
          for (final category in HabitCategory.values) ...<Widget>[
            const SizedBox(width: 8),
            ChoiceChip(
              key: Key('filter_${category.name}'),
              label: Text(category.label),
              selected: selected == category,
              onSelected: (_) => onSelected(category),
            ),
          ],
        ],
      ),
    );
  }
}
