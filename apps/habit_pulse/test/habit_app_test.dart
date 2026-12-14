import 'package:flutter_test/flutter_test.dart';
import 'package:habit_pulse/app.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('renders habits and navigates to detail and stats screens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const HabitPulseApp());
    await tester.pumpAndSettle();

    expect(find.text('Morning Walk'), findsOneWidget);
    expect(find.byKey(const Key('completion_summary')), findsOneWidget);

    await tester.tap(find.byKey(const Key('habit_tile_h1')));
    await tester.pumpAndSettle();
    expect(find.text('Habit Details'), findsOneWidget);
    expect(find.text('Morning Walk'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('stats_button')));
    await tester.pumpAndSettle();
    expect(find.text('Habit Stats'), findsOneWidget);
  });
}
