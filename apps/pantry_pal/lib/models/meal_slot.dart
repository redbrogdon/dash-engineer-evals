/// Meal period within a day.
enum MealPeriod {
  breakfast('Breakfast'),
  lunch('Lunch'),
  dinner('Dinner');

  const MealPeriod(this.label);

  /// Display label for the meal period.
  final String label;
}

/// Planned meal linked to required pantry item IDs.
final class MealSlot {
  const MealSlot({
    required this.id,
    required this.weekday,
    required this.period,
    required this.title,
    required this.ingredientIds,
  });

  final String id;
  final int weekday;
  final MealPeriod period;
  final String title;
  final List<String> ingredientIds;

  /// Short weekday label (`Mon`..`Sun`).
  String get weekdayLabel => switch (weekday) {
        1 => 'Mon',
        2 => 'Tue',
        3 => 'Wed',
        4 => 'Thu',
        5 => 'Fri',
        6 => 'Sat',
        7 => 'Sun',
        _ => 'Day $weekday',
      };
}
