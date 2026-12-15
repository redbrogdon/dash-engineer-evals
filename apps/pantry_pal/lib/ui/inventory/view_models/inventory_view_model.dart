import 'package:flutter/foundation.dart';

import '../../../models/pantry_item.dart';
import '../../../repositories/pantry_repository.dart';

/// ViewModel managing the Inventory tab filter state and stock mutations.
final class InventoryViewModel extends ChangeNotifier {
  InventoryViewModel({required PantryRepository repository})
      : _repository = repository {
    _repository.snapshot.addListener(_onSnapshotChanged);
  }

  final PantryRepository _repository;
  PantryCategory? _selectedCategory;
  bool _disposed = false;

  /// Currently selected category filter, or `null` for all active items.
  PantryCategory? get selectedCategory => _selectedCategory;

  /// All active pantry items from the repository.
  List<PantryItem> get activeItems => _repository.snapshot.value.activeItems;

  /// Active items matching [selectedCategory].
  List<PantryItem> get visibleItems {
    final PantryCategory? filter = _selectedCategory;
    if (filter == null) {
      return activeItems;
    }
    return List<PantryItem>.unmodifiable(
      activeItems.where((PantryItem item) => item.category == filter),
    );
  }

  /// Number of active items currently below their target quantity.
  int get lowStockCount =>
      activeItems.where((PantryItem item) => item.isLowStock).length;

  /// Selects [category] (`null` clears the filter).
  void selectCategory(PantryCategory? category) {
    if (_disposed || _selectedCategory == category) {
      return;
    }
    _selectedCategory = category;
    notifyListeners();
  }

  /// Increments stock quantity for [itemId] by 1.
  void incrementItem(String itemId) {
    _repository.adjustQuantity(itemId, 1);
  }

  /// Decrements stock quantity for [itemId] by 1 (clamped at 0).
  void decrementItem(String itemId) {
    _repository.adjustQuantity(itemId, -1);
  }

  /// Archives [itemId] so it moves out of the active inventory list.
  void archiveItem(String itemId) {
    _repository.setArchived(itemId, archived: true);
  }

  /// Looks up a single item by [itemId].
  PantryItem? findById(String itemId) =>
      _repository.snapshot.value.itemById(itemId);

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
