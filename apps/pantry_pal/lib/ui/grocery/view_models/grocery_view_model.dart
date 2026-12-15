import 'package:flutter/foundation.dart';

import '../../../models/grocery_entry.dart';
import '../../../repositories/pantry_repository.dart';

/// ViewModel managing the Grocery shopping list and low-stock sync.
final class GroceryViewModel extends ChangeNotifier {
  GroceryViewModel({required PantryRepository repository})
      : _repository = repository {
    _repository.snapshot.addListener(_onSnapshotChanged);
  }

  final PantryRepository _repository;
  bool _disposed = false;

  /// Current grocery list entries.
  List<GroceryEntry> get entries => _repository.snapshot.value.groceries;

  /// Number of entries currently checked off.
  int get checkedCount =>
      entries.where((GroceryEntry entry) => entry.isChecked).length;

  /// Toggles checked state for [entryId].
  void toggleChecked(String entryId) {
    _repository.toggleGroceryChecked(entryId);
  }

  /// Removes all checked entries from the shopping list.
  void clearChecked() {
    _repository.clearCheckedGroceries();
  }

  /// Appends any low-stock pantry items not already listed.
  int syncLowStock() => _repository.syncLowStockToGroceries();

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
