import 'package:material_ui/material_ui.dart';

import 'screens/catalog_screen.dart';

void main() {
  runApp(const ShopQuickApp());
}

class ShopQuickApp extends StatelessWidget {
  const ShopQuickApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShopQuick',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const CatalogScreen(),
    );
  }
}
