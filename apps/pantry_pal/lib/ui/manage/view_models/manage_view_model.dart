import 'package:material_ui/material_ui.dart';

import '../../../models/pantry_item.dart';
import '../../../models/pantry_settings.dart';
import '../../../repositories/pantry_repository.dart';

/// ViewModel powering the Manage tab (archived items and preferences).
final class ManageViewModel extends ChangeNotifier {
  ManageViewModel({required PantryRepository repository})
      : _repository = repository {
    _repository.snapshot.addListener(_onSnapshotChanged);
  }

  final PantryRepository _repository;
  bool _disposed = false;

  /// Current persisted preferences.
  PantrySettings get settings => _repository.snapshot.value.settings;

  /// Archived pantry items available for restoration.
  List<PantryItem> get archivedItems =>
      _repository.snapshot.value.archivedItems;

  /// Updates the app theme mode preference.
  void setThemeMode(ThemeMode mode) {
    _repository.updateSettings(settings.copyWith(themeMode: mode));
  }

  /// Toggles low-stock alert indicators.
  void setLowStockAlertsEnabled(bool enabled) {
    _repository.updateSettings(
      settings.copyWith(lowStockAlertsEnabled: enabled),
    );
  }

  /// Restores an archived pantry item back to active inventory.
  void restoreItem(String itemId) {
    _repository.setArchived(itemId, archived: false);
  }

  void _onSnapshotChanged() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _repository.snapshot.removeListener(_onSnapshotChanged);
    super.dispose();
  }
}
