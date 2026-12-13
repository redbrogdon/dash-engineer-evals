import 'package:flutter_test/flutter_test.dart';
import 'package:notes_board/main.dart';

void main() {
  testWidgets('renders initial notes board', (WidgetTester tester) async {
    await tester.pumpWidget(const NotesBoardApp());
    expect(find.text('Quarterly Roadmap'), findsOneWidget);
    expect(find.text('Release Checklist'), findsOneWidget);
  });
}
