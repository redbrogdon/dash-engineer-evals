import 'cadence.dart';

/// Summary of upcoming due occurrences within a fixed calendar window.
final class RestockWindowSummary {
  /// Creates an immutable [RestockWindowSummary].
  const RestockWindowSummary({
    required this.totalDueCount,
    required this.nextDueDate,
    required this.dueDates,
  });

  /// Total number of occurrences inside the inspected window.
  final int totalDueCount;

  /// Earliest due date in the window, or `null` if none match.
  final DateTime? nextDueDate;

  /// Ordered UTC dates (midnight) matching the cadence in the window.
  final List<DateTime> dueDates;
}

/// Computes upcoming due dates for [cadence] over [windowDays] starting at [fromDate].
RestockWindowSummary calculateRestockWindow({
  required RecurrenceCadence cadence,
  required DateTime anchorDate,
  required DateTime fromDate,
  int windowDays = 14,
}) {
  if (windowDays < 1) {
    throw ArgumentError.value(
      windowDays,
      'windowDays',
      'Window must be at least 1 day.',
    );
  }

  final DateTime start = DateTime.utc(
    fromDate.year,
    fromDate.month,
    fromDate.day,
  );
  final List<DateTime> matches = <DateTime>[];

  for (int offset = 0; offset < windowDays; offset++) {
    final DateTime candidate = start.add(Duration(days: offset));
    if (cadence.isDueOn(candidate, anchorDate: anchorDate)) {
      matches.add(candidate);
    }
  }

  return RestockWindowSummary(
    totalDueCount: matches.length,
    nextDueDate: matches.isEmpty ? null : matches.first,
    dueDates: List<DateTime>.unmodifiable(matches),
  );
}

/// Calculates the integer stock coverage percentage (`0..100`) for [currentQty]
/// against [targetQty].
int computeStockCoveragePercent({
  required int currentQty,
  required int targetQty,
}) {
  if (targetQty <= 0) {
    return 100;
  }
  if (currentQty <= 0) {
    return 0;
  }
  final int raw = ((currentQty * 100) / targetQty).round();
  return raw.clamp(0, 100);
}
