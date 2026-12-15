import 'package:material_ui/material_ui.dart';

import 'design_tokens.dart';

/// Light and dark Material 3 themes backed by [ColorScheme.fromSeed].
abstract final class PantryTheme {
  static const Color _seed = Color(0xFF2E6B55);

  static ThemeData light() {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: Brightness.light,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      extensions: const <ThemeExtension<dynamic>>[PantryTokens()],
    );
  }

  static ThemeData dark() {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: Brightness.dark,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      extensions: const <ThemeExtension<dynamic>>[PantryTokens()],
    );
  }
}
