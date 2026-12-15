import 'package:flutter/foundation.dart';

import '../../../models/meal_slot.dart';
import '../../../models/pantry_item.dart';
import '../../../repositories/pantry_repository.dart';

/// ViewModel exposing planned meals and missing ingredient counts.
final class MealPlanViewModel extends ChangeNotifier {
  MealPlanViewModel({required PantryRepository repository})
      : _repository = repository {
    _repository.snapshot.addListener(_onSnapshotChanged);
  }

  final PantryRepository _repository;
  bool _disposed = false;

  /// Ordered weekly meal slots.
  List<MealSlot> get meals => _repository.snapshot.value.meals;

  /// Returns names of ingredients for [meal] that are currently out of stock.
  List<String> missingIngredientsFor(MealSlot meal) {
    final PantrySnapshot snap = _repository.snapshot.value;
    final List<String> missing = <String>[];
    for (final String id in meal.ingredientIds) {
      final PantryItem? item = snap.itemById(id);
      if (item == null || item.quantity <= 0) {
        missing.add(item?.name ?? id);
      }
    }
    return List<String>.unmodifiable(missing);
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
