/// Single item on the active grocery shopping list.
final class GroceryEntry {
  const GroceryEntry({
    required this.id,
    required this.label,
    required this.neededCount,
    this.linkedItemId,
    this.isChecked = false,
  });

  final String id;
  final String label;
  final int neededCount;
  final String? linkedItemId;
  final bool isChecked;

  GroceryEntry copyWith({
    String? label,
    int? neededCount,
    bool? isChecked,
  }) {
    return GroceryEntry(
      id: id,
      label: label ?? this.label,
      neededCount: neededCount ?? this.neededCount,
      linkedItemId: linkedItemId,
      isChecked: isChecked ?? this.isChecked,
    );
  }
}
