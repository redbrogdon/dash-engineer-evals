import 'package:material_ui/material_ui.dart';

import '../models/habit.dart';

class HabitTile extends StatelessWidget {
  const HabitTile({
    required this.habit,
    required this.onToggle,
    required this.onTap,
    super.key,
  });

  final Habit habit;
  final VoidCallback onToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        key: Key('habit_tile_${habit.id}'),
        leading: Checkbox(
          key: Key('habit_checkbox_${habit.id}'),
          value: habit.completedToday,
          onChanged: (_) => onToggle(),
        ),
        title: Text(habit.title),
        subtitle: Text('${habit.category.label} • ${habit.streakDays}d streak'),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
