/// Describes how frequently a recurring pantry or meal task repeats.
enum CadenceKind {
  /// Repeats every calendar day.
  daily,

  /// Repeats on specific ISO weekdays (`1` = Monday .. `7` = Sunday).
  weekdays,

  /// Repeats every `intervalDays` days starting from an anchor date.
  interval,
}

/// Immutable recurrence schedule supporting daily, weekday, and interval rules.
final class RecurrenceCadence {
  /// Creates a daily recurrence cadence.
  const RecurrenceCadence.daily()
      : kind = CadenceKind.daily,
        weekdays = const <int>{},
        intervalDays = 1;

  /// Creates a weekday recurrence cadence using ISO weekdays (`1..7`).
  RecurrenceCadence.weekdays(Iterable<int> isoWeekdays)
      : kind = CadenceKind.weekdays,
        weekdays = Set<int>.unmodifiable(
          isoWeekdays.where((int d) => d >= 1 && d <= 7),
        ),
        intervalDays = 1 {
    if (weekdays.isEmpty) {
      throw ArgumentError.value(
        isoWeekdays,
        'isoWeekdays',
        'At least one ISO weekday (1..7) is required.',
      );
    }
  }

  /// Creates an interval recurrence repeating every [days] days (`>= 1`).
  RecurrenceCadence.everyDays(int days)
      : kind = CadenceKind.interval,
        weekdays = const <int>{},
        intervalDays = days {
    if (days < 1) {
      throw ArgumentError.value(days, 'days', 'Interval must be at least 1.');
    }
  }

  /// The type of recurrence rule.
  final CadenceKind kind;

  /// Allowed ISO weekdays (`1` = Monday .. `7` = Sunday) for [CadenceKind.weekdays].
  final Set<int> weekdays;

  /// Number of days between occurrences for [CadenceKind.interval].
  final int intervalDays;

  /// Returns whether [date] matches this cadence relative to [anchorDate].
  bool isDueOn(DateTime date, {required DateTime anchorDate}) {
    final DateTime normalizedDate = DateTime.utc(
      date.year,
      date.month,
      date.day,
    );
    final DateTime normalizedAnchor = DateTime.utc(
      anchorDate.year,
      anchorDate.month,
      anchorDate.day,
    );
    if (normalizedDate.isBefore(normalizedAnchor)) {
      return false;
    }

    return switch (kind) {
      CadenceKind.daily => true,
      CadenceKind.weekdays => weekdays.contains(normalizedDate.weekday),
      CadenceKind.interval =>
        normalizedDate.difference(normalizedAnchor).inDays % intervalDays == 0,
    };
  }

  /// Produces a compact human-readable label describing the cadence.
  String describe() {
    return switch (kind) {
      CadenceKind.daily => 'Every day',
      CadenceKind.interval =>
        intervalDays == 1 ? 'Every day' : 'Every $intervalDays days',
      CadenceKind.weekdays => _describeWeekdays(),
    };
  }

  String _describeWeekdays() {
    const Map<int, String> names = <int, String>{
      1: 'Mon',
      2: 'Tue',
      3: 'Wed',
      4: 'Thu',
      5: 'Fri',
      6: 'Sat',
      7: 'Sun',
    };
    final List<int> sorted = weekdays.toList()..sort();
    return sorted.map((int d) => names[d]!).join(', ');
  }
}
