import 'package:material_ui/material_ui.dart';

import 'screens/notes_board_screen.dart';

void main() {
  runApp(const NotesBoardApp());
}

class NotesBoardApp extends StatelessWidget {
  const NotesBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes Board',
      theme: ThemeData(useMaterial3: true),
      home: const NotesBoardScreen(),
    );
  }
}
