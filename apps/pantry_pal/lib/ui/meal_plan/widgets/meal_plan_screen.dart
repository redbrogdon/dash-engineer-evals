import 'package:material_ui/material_ui.dart';

import '../../../models/meal_slot.dart';
import '../../core/themes/design_tokens.dart';
import '../../core/ui/app_card.dart';
import '../../core/ui/app_empty_state.dart';
import '../../core/ui/app_section_header.dart';
import '../view_models/meal_plan_view_model.dart';

/// Meal Plan tab displaying scheduled meals and missing ingredient alerts.
class MealPlanScreen extends StatelessWidget {
  const MealPlanScreen({super.key, required this.viewModel});

  final MealPlanViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final PantryTokens tokens = PantryTokens.of(context);
    return ListenableBuilder(
      listenable: viewModel,
      builder: (BuildContext context, Widget? _) {
        final List<MealSlot> meals = viewModel.meals;
        return Scaffold(
          appBar: AppBar(title: const Text('Meal Plan')),
          body: SafeArea(
            child: meals.isEmpty
                ? const AppEmptyState(
                    icon: Icons.restaurant_menu_outlined,
                    title: 'No meals planned',
                    description:
                        'Add weekly meals to check ingredient readiness.',
                  )
                : ListView(
                    padding: EdgeInsets.all(tokens.spaceUnit * 2),
                    children: <Widget>[
                      const AppSectionHeader(title: 'This Week'),
                      for (final MealSlot meal in meals) ...<Widget>[
                        _MealSlotCard(
                          meal: meal,
                          missingIngredients: viewModel.missingIngredientsFor(
                            meal,
                          ),
                        ),
                        SizedBox(height: tokens.spaceUnit * 1.25),
                      ],
                    ],
                  ),
          ),
        );
      },
    );
  }
}

class _MealSlotCard extends StatelessWidget {
  const _MealSlotCard({
    required this.meal,
    required this.missingIngredients,
  });

  final MealSlot meal;
  final List<String> missingIngredients;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final PantryTokens tokens = PantryTokens.of(context);
    final bool ready = missingIngredients.isEmpty;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '${meal.weekdayLabel} · ${meal.period.label}',
            style: theme.textTheme.labelMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: tokens.spaceUnit * 0.5),
          Text(meal.title, style: theme.textTheme.titleMedium),
          SizedBox(height: tokens.spaceUnit),
          Text(
            ready
                ? 'All ingredients in stock'
                : 'Missing: ${missingIngredients.join(', ')}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: ready ? scheme.primary : scheme.error,
            ),
          ),
        ],
      ),
    );
  }
}
