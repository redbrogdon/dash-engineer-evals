import 'package:flutter/foundation.dart';

import '../models/grocery_entry.dart';
import '../models/meal_slot.dart';
import '../models/pantry_item.dart';
import '../models/pantry_settings.dart';

/// Immutable snapshot of all pantry, meal, grocery, and settings state.
final class PantrySnapshot {
  const PantrySnapshot({
    required this.items,
    required this.meals,
    required this.groceries,
    required this.settings,
  });

  final List<PantryItem> items;
  final List<MealSlot> meals;
  final List<GroceryEntry> groceries;
  final PantrySettings settings;

  /// Active (non-archived) pantry items.
  List<PantryItem> get activeItems => List<PantryItem>.unmodifiable(
        items.where((PantryItem item) => !item.isArchived),
      );

  /// Archived pantry items.
  List<PantryItem> get archivedItems => List<PantryItem>.unmodifiable(
        items.where((PantryItem item) => item.isArchived),
      );

  /// Looks up a single pantry item by [id], or returns `null`.
  PantryItem? itemById(String id) {
    for (final PantryItem item in items) {
      if (item.id == id) {
        return item;
      }
    }
    return null;
  }
}

/// Abstract repository contract for Pantry Pal data operations.
abstract interface class PantryRepository {
  /// Reactive snapshot listened to by feature ViewModels.
  ValueListenable<PantrySnapshot> get snapshot;

  /// Adjusts an item's stock quantity by [delta], clamping at `0`.
  void adjustQuantity(String itemId, int delta);

  /// Archives or restores an item by [itemId].
  void setArchived(String itemId, {required bool archived});

  /// Toggles the checked state of a grocery entry.
  void toggleGroceryChecked(String entryId);

  /// Clears all checked entries from the grocery list.
  void clearCheckedGroceries();

  /// Adds low-stock active items that are not already on the grocery list.
  int syncLowStockToGroceries();

  /// Updates application settings.
  void updateSettings(PantrySettings next);

  /// Releases internal resources.
  void dispose();
}
