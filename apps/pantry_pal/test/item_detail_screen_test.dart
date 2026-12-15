import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_pal/app.dart';

void main() {
  testWidgets('opens item detail, restocks, and returns to inventory', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PantryPalApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Rolled Oats'));
    await tester.pumpAndSettle();

    expect(find.text('1 of 3 bags'), findsOneWidget);

    await tester.tap(find.text('Restock 1'));
    await tester.pumpAndSettle();
    expect(find.text('2 of 3 bags'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Pantry Staples'), findsOneWidget);
  });
}
