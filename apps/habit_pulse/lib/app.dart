import 'package:material_ui/material_ui.dart';

import 'repositories/habit_repository.dart';
import 'screens/habit_detail_screen.dart';
import 'screens/habit_list_screen.dart';
import 'screens/stats_screen.dart';
import 'view_models/habit_list_view_model.dart';

abstract final class HabitPulseRoutes {
  static const String home = '/';
  static const String detail = '/habit';
  static const String stats = '/stats';
}

class HabitPulseApp extends StatefulWidget {
  const HabitPulseApp({
    this.repository,
    super.key,
  });

  final HabitRepository? repository;

  @override
  State<HabitPulseApp> createState() => _HabitPulseAppState();
}

class _HabitPulseAppState extends State<HabitPulseApp> {
  late final HabitListViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = HabitListViewModel(
      repository: widget.repository ?? InMemoryHabitRepository(),
    );
    _viewModel.loadHabits();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Pulse',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00695C)),
        useMaterial3: true,
      ),
      initialRoute: HabitPulseRoutes.home,
      onGenerateRoute: (RouteSettings settings) {
        switch (settings.name) {
          case HabitPulseRoutes.detail:
            final habitId = settings.arguments as String? ?? '';
            return MaterialPageRoute<void>(
              builder: (_) => HabitDetailScreen(
                viewModel: _viewModel,
                habitId: habitId,
              ),
              settings: settings,
            );
          case HabitPulseRoutes.stats:
            return MaterialPageRoute<void>(
              builder: (_) => StatsScreen(viewModel: _viewModel),
              settings: settings,
            );
          case HabitPulseRoutes.home:
          default:
            return MaterialPageRoute<void>(
              builder: (_) => HabitListScreen(viewModel: _viewModel),
              settings: settings,
            );
        }
      },
    );
  }
}
