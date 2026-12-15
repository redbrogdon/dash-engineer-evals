import 'package:material_ui/material_ui.dart';

import '../../../models/pantry_item.dart';
import '../../core/themes/design_tokens.dart';
import '../../core/ui/app_empty_state.dart';
import '../../core/ui/app_section_header.dart';
import '../view_models/inventory_view_model.dart';
import 'category_filter_bar.dart';
import 'item_tile.dart';

/// Primary Inventory tab listing active pantry staples and category filters.
class InventoryScreen extends StatelessWidget {
  const InventoryScreen({
    super.key,
    required this.viewModel,
    required this.onOpenItem,
  });

  final InventoryViewModel viewModel;
  final ValueChanged<String> onOpenItem;

  @override
  Widget build(BuildContext context) {
    final PantryTokens tokens = PantryTokens.of(context);
    return ListenableBuilder(
      listenable: viewModel,
      builder: (BuildContext context, Widget? _) {
        final List<PantryItem> items = viewModel.visibleItems;
        return Scaffold(
          appBar: AppBar(title: const Text('Inventory')),
          body: SafeArea(
            child: ListView(
              padding: EdgeInsets.all(tokens.spaceUnit * 2),
              children: <Widget>[
                AppSectionHeader(
                  title: 'Pantry Staples',
                  trailing: Text('${viewModel.lowStockCount} low'),
                ),
                CategoryFilterBar(
                  selectedCategory: viewModel.selectedCategory,
                  onSelected: viewModel.selectCategory,
                ),
                SizedBox(height: tokens.spaceUnit * 2),
                if (items.isEmpty)
                  AppEmptyState(
                    icon: Icons.kitchen_outlined,
                    title: 'No items in this category',
                    description:
                        'Select another category or clear the active filter.',
                    actionLabel:
                        viewModel.selectedCategory != null ? 'Show all' : null,
                    onAction: viewModel.selectedCategory != null
                        ? () => viewModel.selectCategory(null)
                        : null,
                  )
                else
                  for (final PantryItem item in items) ...<Widget>[
                    ItemTile(
                      item: item,
                      onOpenDetail: () => onOpenItem(item.id),
                      onIncrement: () => viewModel.incrementItem(item.id),
                      onDecrement: () => viewModel.decrementItem(item.id),
                    ),
                    SizedBox(height: tokens.spaceUnit * 1.25),
                  ],
              ],
            ),
          ),
        );
      },
    );
  }
}
