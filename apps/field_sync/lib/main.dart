import 'package:material_ui/material_ui.dart';

import 'screens/sync_status_screen.dart';

void main() {
  runApp(const FieldSyncApp());
}

class FieldSyncApp extends StatelessWidget {
  const FieldSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FieldSync',
      theme: ThemeData(useMaterial3: true),
      home: const SyncStatusScreen(),
    );
  }
}
