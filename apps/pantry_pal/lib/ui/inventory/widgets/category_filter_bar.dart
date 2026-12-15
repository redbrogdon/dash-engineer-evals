import 'package:material_ui/material_ui.dart';

import '../../../models/pantry_item.dart';
import '../../core/themes/design_tokens.dart';

/// Horizontal wrapping bar of category filter chips for the Inventory tab.
class CategoryFilterBar extends StatelessWidget {
  const CategoryFilterBar({
    super.key,
    required this.selectedCategory,
    required this.onSelected,
  });

  final PantryCategory? selectedCategory;
  final ValueChanged<PantryCategory?> onSelected;

  @override
  Widget build(BuildContext context) {
    final PantryTokens tokens = PantryTokens.of(context);
    return Wrap(
      spacing: tokens.spaceUnit,
      runSpacing: tokens.spaceUnit,
      children: <Widget>[
        ChoiceChip(
          label: const Text('All'),
          selected: selectedCategory == null,
          onSelected: (_) => onSelected(null),
        ),
        for (final PantryCategory category in PantryCategory.values)
          ChoiceChip(
            label: Text(category.label),
            selected: selectedCategory == category,
            onSelected: (_) => onSelected(category),
          ),
      ],
    );
  }
}
