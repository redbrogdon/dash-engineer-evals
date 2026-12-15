import 'package:material_ui/material_ui.dart';

import '../../../models/grocery_entry.dart';
import '../../core/themes/design_tokens.dart';
import '../../core/ui/app_card.dart';
import '../../core/ui/app_empty_state.dart';
import '../../core/ui/app_section_header.dart';
import '../view_models/grocery_view_model.dart';

/// Grocery tab with check-off toggles, low-stock sync, and clear action.
class GroceryScreen extends StatelessWidget {
  const GroceryScreen({super.key, required this.viewModel});

  final GroceryViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final PantryTokens tokens = PantryTokens.of(context);
    return ListenableBuilder(
      listenable: viewModel,
      builder: (BuildContext context, Widget? _) {
        final List<GroceryEntry> entries = viewModel.entries;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Grocery'),
            actions: <Widget>[
              IconButton(
                tooltip: 'Sync low-stock items',
                onPressed: viewModel.syncLowStock,
                icon: const Icon(Icons.sync),
              ),
              if (viewModel.checkedCount > 0)
                IconButton(
                  tooltip: 'Clear checked items',
                  onPressed: viewModel.clearChecked,
                  icon: const Icon(Icons.cleaning_services_outlined),
                ),
            ],
          ),
          body: SafeArea(
            child: entries.isEmpty
                ? AppEmptyState(
                    icon: Icons.shopping_cart_outlined,
                    title: 'Grocery list is clear',
                    description:
                        'Sync low-stock pantry staples to populate your list.',
                    actionLabel: 'Sync low-stock items',
                    onAction: viewModel.syncLowStock,
                  )
                : ListView(
                    padding: EdgeInsets.all(tokens.spaceUnit * 2),
                    children: <Widget>[
                      AppSectionHeader(
                        title: 'Shopping List',
                        trailing: Text('${entries.length} items'),
                      ),
                      for (final GroceryEntry entry in entries) ...<Widget>[
                        AppCard(
                          padding: EdgeInsets.zero,
                          child: CheckboxListTile(
                            value: entry.isChecked,
                            onChanged: (_) => viewModel.toggleChecked(entry.id),
                            title: Text(entry.label),
                            subtitle: Text('Need ${entry.neededCount}'),
                          ),
                        ),
                        SizedBox(height: tokens.spaceUnit),
                      ],
                    ],
                  ),
          ),
        );
      },
    );
  }
}
