import 'package:material_ui/material_ui.dart';

import '../view_models/habit_list_view_model.dart';
import '../widgets/empty_habits_view.dart';

class HabitDetailScreen extends StatelessWidget {
  const HabitDetailScreen({
    required this.viewModel,
    required this.habitId,
    super.key,
  });

  final HabitListViewModel viewModel;
  final String habitId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Habit Details')),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (BuildContext context, Widget? child) {
          final habit = viewModel.findById(habitId);
          if (habit == null) {
            return const EmptyHabitsView(message: 'Habit not found.');
          }
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  habit.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text('Category: ${habit.category.label}'),
                const SizedBox(height: 4),
                Text('Current streak: ${habit.streakDays} days'),
                const SizedBox(height: 24),
                FilledButton.icon(
                  key: const Key('detail_toggle_button'),
                  onPressed: () => viewModel.toggleHabit(habit.id),
                  icon: Icon(
                    habit.completedToday
                        ? Icons.undo
                        : Icons.check_circle_outline,
                  ),
                  label: Text(
                    habit.completedToday
                        ? 'Mark Incomplete'
                        : 'Mark Completed Today',
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
