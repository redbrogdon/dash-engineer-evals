import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_pal/app.dart';

void main() {
  testWidgets('navigates across all four Pantry Pal tabs cleanly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PantryPalApp());
    await tester.pumpAndSettle();

    expect(find.text('Pantry Staples'), findsOneWidget);
    expect(find.text('Rolled Oats'), findsOneWidget);

    await tester.tap(find.text('Meals'));
    await tester.pumpAndSettle();
    expect(find.text('Spiced Red Lentil Soup'), findsOneWidget);

    await tester.tap(find.text('Grocery'));
    await tester.pumpAndSettle();
    expect(find.text('Shopping List'), findsOneWidget);

    await tester.tap(find.text('Manage'));
    await tester.pumpAndSettle();
    expect(find.text('Preferences'), findsOneWidget);
    expect(find.text('Saffron Threads'), findsOneWidget);
  });
}
