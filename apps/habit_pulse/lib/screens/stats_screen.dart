import 'package:material_ui/material_ui.dart';

import '../view_models/habit_list_view_model.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({
    required this.viewModel,
    super.key,
  });

  final HabitListViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Habit Stats')),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (BuildContext context, Widget? child) {
          final filtered = viewModel.filteredHabits;
          final completed = viewModel.completedFilteredCount;
          final pct = (viewModel.completionRate * 100).round();
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Completion Rate: $pct%',
                  key: const Key('stats_completion_rate'),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                Text(
                  'Completed: $completed of ${filtered.length}',
                  key: const Key('stats_completed_count'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
