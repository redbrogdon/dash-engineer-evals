import 'package:counter_clean/main.dart';
import 'package:counter_clean/models/counter_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CounterController', () {
    test('increments and decrements by selected step', () {
      final controller = CounterController();
      addTearDown(controller.dispose);

      expect(controller.state.value, 0);
      controller.increment();
      expect(controller.state.value, 1);

      controller.selectStep(5);
      controller.increment();
      expect(controller.state.value, 6);

      controller.decrement();
      expect(controller.state.value, 1);

      controller.reset();
      expect(controller.state.value, 0);
    });
  });

  group('CounterApp widget', () {
    testWidgets('updates displayed count when buttons are tapped', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const CounterApp());

      expect(find.byKey(const Key('counter_value')), findsOneWidget);
      expect(find.text('0'), findsOneWidget);

      await tester.tap(find.byKey(const Key('increment_button')));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.text('+5'));
      await tester.pump();
      await tester.tap(find.byKey(const Key('increment_button')));
      await tester.pump();
      expect(find.text('6'), findsOneWidget);

      await tester.tap(find.byKey(const Key('reset_button')));
      await tester.pump();
      expect(find.text('0'), findsOneWidget);
    });
  });
}
