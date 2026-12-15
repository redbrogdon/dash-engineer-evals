import 'package:schedule_core/schedule_core.dart';
import 'package:test/test.dart';

void main() {
  group('RecurrenceCadence', () {
    final DateTime anchor = DateTime.utc(2026, 1, 5); // Monday

    test('daily cadence matches every date on or after anchor', () {
      const RecurrenceCadence cadence = RecurrenceCadence.daily();
      expect(cadence.isDueOn(DateTime.utc(2026, 1, 4), anchorDate: anchor),
          isFalse);
      expect(cadence.isDueOn(DateTime.utc(2026, 1, 5), anchorDate: anchor),
          isTrue);
      expect(cadence.isDueOn(DateTime.utc(2026, 1, 8), anchorDate: anchor),
          isTrue);
      expect(cadence.describe(), 'Every day');
    });

    test('weekdays cadence matches only configured ISO weekdays', () {
      final RecurrenceCadence cadence =
          RecurrenceCadence.weekdays(const <int>[1, 4]);
      expect(cadence.isDueOn(DateTime.utc(2026, 1, 5), anchorDate: anchor),
          isTrue); // Mon
      expect(cadence.isDueOn(DateTime.utc(2026, 1, 6), anchorDate: anchor),
          isFalse); // Tue
      expect(cadence.isDueOn(DateTime.utc(2026, 1, 8), anchorDate: anchor),
          isTrue); // Thu
      expect(cadence.describe(), 'Mon, Thu');
    });

    test('interval cadence repeats every N days from anchor', () {
      final RecurrenceCadence cadence = RecurrenceCadence.everyDays(3);
      expect(cadence.isDueOn(DateTime.utc(2026, 1, 5), anchorDate: anchor),
          isTrue);
      expect(cadence.isDueOn(DateTime.utc(2026, 1, 7), anchorDate: anchor),
          isFalse);
      expect(cadence.isDueOn(DateTime.utc(2026, 1, 8), anchorDate: anchor),
          isTrue);
      expect(cadence.describe(), 'Every 3 days');
    });
  });

  group('RestockWindowSummary & coverage', () {
    test('calculateRestockWindow collects upcoming matches in order', () {
      final RecurrenceCadence cadence = RecurrenceCadence.everyDays(5);
      final RestockWindowSummary summary = calculateRestockWindow(
        cadence: cadence,
        anchorDate: DateTime.utc(2026, 1, 1),
        fromDate: DateTime.utc(2026, 1, 1),
        windowDays: 12,
      );

      expect(summary.totalDueCount, 3);
      expect(summary.nextDueDate, DateTime.utc(2026, 1, 1));
      expect(
        summary.dueDates,
        equals(<DateTime>[
          DateTime.utc(2026, 1, 1),
          DateTime.utc(2026, 1, 6),
          DateTime.utc(2026, 1, 11),
        ]),
      );
    });

    test('computeStockCoveragePercent clamps to 0..100', () {
      expect(computeStockCoveragePercent(currentQty: 0, targetQty: 4), 0);
      expect(computeStockCoveragePercent(currentQty: 2, targetQty: 4), 50);
      expect(computeStockCoveragePercent(currentQty: 6, targetQty: 4), 100);
      expect(computeStockCoveragePercent(currentQty: 0, targetQty: 0), 100);
    });
  });
}
