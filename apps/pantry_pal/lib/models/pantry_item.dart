import 'package:schedule_core/schedule_core.dart';

/// Storage category for a pantry staple.
enum PantryCategory {
  produce('Produce'),
  dryGoods('Dry Goods'),
  dairy('Dairy'),
  spices('Spices');

  const PantryCategory(this.label);

  /// User-facing category display label.
  final String label;
}

/// Immutable pantry inventory item with restock cadence metadata.
final class PantryItem {
  const PantryItem({
    required this.id,
    required this.name,
    required this.category,
    required this.quantity,
    required this.targetQuantity,
    required this.unit,
    this.cadence = const RecurrenceCadence.daily(),
    this.isArchived = false,
  });

  final String id;
  final String name;
  final PantryCategory category;
  final int quantity;
  final int targetQuantity;
  final String unit;
  final RecurrenceCadence cadence;
  final bool isArchived;

  /// Whether current stock is strictly below the target restock threshold.
  bool get isLowStock => quantity < targetQuantity;

  /// Coverage percentage (`0..100`) calculated via `schedule_core`.
  int get coveragePercent => computeStockCoveragePercent(
        currentQty: quantity,
        targetQty: targetQuantity,
      );

  PantryItem copyWith({
    String? name,
    PantryCategory? category,
    int? quantity,
    int? targetQuantity,
    String? unit,
    RecurrenceCadence? cadence,
    bool? isArchived,
  }) {
    return PantryItem(
      id: id,
      name: name ?? this.name,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      targetQuantity: targetQuantity ?? this.targetQuantity,
      unit: unit ?? this.unit,
      cadence: cadence ?? this.cadence,
      isArchived: isArchived ?? this.isArchived,
    );
  }
}
