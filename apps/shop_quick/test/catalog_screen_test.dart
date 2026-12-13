import 'package:flutter_test/flutter_test.dart';
import 'package:shop_quick/main.dart';

void main() {
  testWidgets('renders catalog items', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopQuickApp());
    expect(find.text('Canvas Backpack'), findsOneWidget);
    expect(find.text('Insulated Bottle'), findsOneWidget);
  });
}
