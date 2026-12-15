import 'package:flutter/foundation.dart';
import 'package:schedule_core/schedule_core.dart';

import '../models/grocery_entry.dart';
import '../models/meal_slot.dart';
import '../models/pantry_item.dart';
import '../models/pantry_settings.dart';
import 'pantry_repository.dart';

/// Deterministic in-memory [PantryRepository] seeded with sample household data.
final class InMemoryPantryRepository implements PantryRepository {
  InMemoryPantryRepository({PantrySnapshot? initialSnapshot})
      : _snapshot = ValueNotifier<PantrySnapshot>(
          initialSnapshot ?? defaultSeed(),
        );

  final ValueNotifier<PantrySnapshot> _snapshot;

  @override
  ValueListenable<PantrySnapshot> get snapshot => _snapshot;

  static PantrySnapshot defaultSeed() {
    return PantrySnapshot(
      items: List<PantryItem>.unmodifiable(<PantryItem>[
        PantryItem(
          id: 'oats',
          name: 'Rolled Oats',
          category: PantryCategory.dryGoods,
          quantity: 1,
          targetQuantity: 3,
          unit: 'bags',
          cadence: RecurrenceCadence.everyDays(7),
        ),
        PantryItem(
          id: 'milk',
          name: 'Whole Milk',
          category: PantryCategory.dairy,
          quantity: 1,
          targetQuantity: 2,
          unit: 'cartons',
          cadence: RecurrenceCadence.weekdays(const <int>[1, 4]),
        ),
        PantryItem(
          id: 'spinach',
          name: 'Baby Spinach',
          category: PantryCategory.produce,
          quantity: 2,
          targetQuantity: 2,
          unit: 'boxes',
          cadence: RecurrenceCadence.everyDays(4),
        ),
        PantryItem(
          id: 'cumin',
          name: 'Ground Cumin',
          category: PantryCategory.spices,
          quantity: 1,
          targetQuantity: 1,
          unit: 'jar',
          cadence: RecurrenceCadence.everyDays(30),
        ),
        PantryItem(
          id: 'lentils',
          name: 'Red Lentils',
          category: PantryCategory.dryGoods,
          quantity: 0,
          targetQuantity: 2,
          unit: 'bags',
          cadence: RecurrenceCadence.everyDays(14),
        ),
        PantryItem(
          id: 'saffron',
          name: 'Saffron Threads',
          category: PantryCategory.spices,
          quantity: 0,
          targetQuantity: 1,
          unit: 'tin',
          cadence: RecurrenceCadence.everyDays(60),
          isArchived: true,
        ),
      ]),
      meals: List<MealSlot>.unmodifiable(const <MealSlot>[
        MealSlot(
          id: 'm1',
          weekday: 1,
          period: MealPeriod.breakfast,
          title: 'Overnight Oats',
          ingredientIds: <String>['oats', 'milk'],
        ),
        MealSlot(
          id: 'm2',
          weekday: 2,
          period: MealPeriod.dinner,
          title: 'Spiced Red Lentil Soup',
          ingredientIds: <String>['lentils', 'cumin', 'spinach'],
        ),
        MealSlot(
          id: 'm3',
          weekday: 4,
          period: MealPeriod.lunch,
          title: 'Wilted Spinach Bowl',
          ingredientIds: <String>['spinach'],
        ),
      ]),
      groceries: List<GroceryEntry>.unmodifiable(const <GroceryEntry>[
        GroceryEntry(
          id: 'g_milk',
          label: 'Whole Milk',
          neededCount: 1,
          linkedItemId: 'milk',
        ),
        GroceryEntry(
          id: 'g_oats',
          label: 'Rolled Oats',
          neededCount: 2,
          linkedItemId: 'oats',
          isChecked: true,
        ),
      ]),
      settings: const PantrySettings(),
    );
  }

  @override
  void adjustQuantity(String itemId, int delta) {
    final PantrySnapshot current = _snapshot.value;
    final List<PantryItem> updated = <PantryItem>[
      for (final PantryItem item in current.items)
        if (item.id == itemId)
          item.copyWith(quantity: (item.quantity + delta).clamp(0, 999))
        else
          item,
    ];
    _snapshot.value = PantrySnapshot(
      items: List<PantryItem>.unmodifiable(updated),
      meals: current.meals,
      groceries: current.groceries,
      settings: current.settings,
    );
  }

  @override
  void setArchived(String itemId, {required bool archived}) {
    final PantrySnapshot current = _snapshot.value;
    final List<PantryItem> updated = <PantryItem>[
      for (final PantryItem item in current.items)
        if (item.id == itemId) item.copyWith(isArchived: archived) else item,
    ];
    _snapshot.value = PantrySnapshot(
      items: List<PantryItem>.unmodifiable(updated),
      meals: current.meals,
      groceries: current.groceries,
      settings: current.settings,
    );
  }

  @override
  void toggleGroceryChecked(String entryId) {
    final PantrySnapshot current = _snapshot.value;
    final List<GroceryEntry> updated = <GroceryEntry>[
      for (final GroceryEntry entry in current.groceries)
        if (entry.id == entryId)
          entry.copyWith(isChecked: !entry.isChecked)
        else
          entry,
    ];
    _snapshot.value = PantrySnapshot(
      items: current.items,
      meals: current.meals,
      groceries: List<GroceryEntry>.unmodifiable(updated),
      settings: current.settings,
    );
  }

  @override
  void clearCheckedGroceries() {
    final PantrySnapshot current = _snapshot.value;
    final List<GroceryEntry> remaining = current.groceries
        .where((GroceryEntry entry) => !entry.isChecked)
        .toList();
    _snapshot.value = PantrySnapshot(
      items: current.items,
      meals: current.meals,
      groceries: List<GroceryEntry>.unmodifiable(remaining),
      settings: current.settings,
    );
  }

  @override
  int syncLowStockToGroceries() {
    final PantrySnapshot current = _snapshot.value;
    final Set<String> existingLinked = current.groceries
        .map((GroceryEntry e) => e.linkedItemId)
        .whereType<String>()
        .toSet();
    final List<GroceryEntry> additions = <GroceryEntry>[];

    for (final PantryItem item in current.activeItems) {
      if (!item.isLowStock || existingLinked.contains(item.id)) {
        continue;
      }
      final int deficit = (item.targetQuantity - item.quantity).clamp(1, 99);
      additions.add(
        GroceryEntry(
          id: 'g_${item.id}',
          label: item.name,
          neededCount: deficit,
          linkedItemId: item.id,
        ),
      );
    }

    if (additions.isEmpty) {
      return 0;
    }

    _snapshot.value = PantrySnapshot(
      items: current.items,
      meals: current.meals,
      groceries: List<GroceryEntry>.unmodifiable(<GroceryEntry>[
        ...current.groceries,
        ...additions,
      ]),
      settings: current.settings,
    );
    return additions.length;
  }

  @override
  void updateSettings(PantrySettings next) {
    final PantrySnapshot current = _snapshot.value;
    _snapshot.value = PantrySnapshot(
      items: current.items,
      meals: current.meals,
      groceries: current.groceries,
      settings: next,
    );
  }

  @override
  void dispose() {
    _snapshot.dispose();
  }
}
