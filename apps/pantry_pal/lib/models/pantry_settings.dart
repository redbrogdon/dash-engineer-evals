import 'package:material_ui/material_ui.dart';

/// User preferences for Pantry Pal.
final class PantrySettings {
  const PantrySettings({
    this.themeMode = ThemeMode.system,
    this.lowStockAlertsEnabled = true,
    this.defaultRestockWindowDays = 7,
  });

  final ThemeMode themeMode;
  final bool lowStockAlertsEnabled;
  final int defaultRestockWindowDays;

  PantrySettings copyWith({
    ThemeMode? themeMode,
    bool? lowStockAlertsEnabled,
    int? defaultRestockWindowDays,
  }) {
    return PantrySettings(
      themeMode: themeMode ?? this.themeMode,
      lowStockAlertsEnabled:
          lowStockAlertsEnabled ?? this.lowStockAlertsEnabled,
      defaultRestockWindowDays:
          defaultRestockWindowDays ?? this.defaultRestockWindowDays,
    );
  }
}
