import 'package:material_ui/material_ui.dart';
import 'package:schedule_core/schedule_core.dart';

import '../../../models/pantry_item.dart';
import '../../core/themes/design_tokens.dart';
import '../../core/ui/app_card.dart';
import '../../core/ui/app_empty_state.dart';
import '../view_models/inventory_view_model.dart';
import 'stock_badge.dart';

/// Detail view for a single pantry item showing restock schedule and actions.
class ItemDetailScreen extends StatelessWidget {
  const ItemDetailScreen({
    super.key,
    required this.itemId,
    required this.viewModel,
    required this.onBack,
  });

  final String itemId;
  final InventoryViewModel viewModel;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final PantryTokens tokens = PantryTokens.of(context);

    return ListenableBuilder(
      listenable: viewModel,
      builder: (BuildContext context, Widget? _) {
        final PantryItem? item = viewModel.findById(itemId);
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: 'Back',
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back),
            ),
            title: Text(item?.name ?? 'Item Detail'),
          ),
          body: SafeArea(
            child: item == null
                ? AppEmptyState(
                    icon: Icons.help_outline,
                    title: 'Item not found',
                    description:
                        'This pantry item may have been removed or renamed.',
                    actionLabel: 'Back to Inventory',
                    onAction: onBack,
                  )
                : _ItemDetailBody(
                    item: item,
                    tokens: tokens,
                    theme: theme,
                    onIncrement: () => viewModel.incrementItem(item.id),
                    onDecrement: () => viewModel.decrementItem(item.id),
                    onArchive: () {
                      viewModel.archiveItem(item.id);
                      onBack();
                    },
                  ),
          ),
        );
      },
    );
  }
}

class _ItemDetailBody extends StatelessWidget {
  const _ItemDetailBody({
    required this.item,
    required this.tokens,
    required this.theme,
    required this.onIncrement,
    required this.onDecrement,
    required this.onArchive,
  });

  final PantryItem item;
  final PantryTokens tokens;
  final ThemeData theme;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onArchive;

  @override
  Widget build(BuildContext context) {
    final RestockWindowSummary window = calculateRestockWindow(
      cadence: item.cadence,
      anchorDate: DateTime.utc(2026, 1, 1),
      fromDate: DateTime.utc(2026, 1, 1),
      windowDays: 14,
    );

    return ListView(
      padding: EdgeInsets.all(tokens.spaceUnit * 2),
      children: <Widget>[
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              StockBadge(item: item),
              SizedBox(height: tokens.spaceUnit * 1.5),
              Text(
                '${item.quantity} of ${item.targetQuantity} ${item.unit}',
                style: theme.textTheme.headlineSmall,
              ),
              SizedBox(height: tokens.spaceUnit),
              Text(
                'Cadence: ${item.cadence.describe()} (${window.totalDueCount} checks in 14d)',
                style: theme.textTheme.bodyMedium,
              ),
              SizedBox(height: tokens.spaceUnit * 2),
              Wrap(
                spacing: tokens.spaceUnit,
                runSpacing: tokens.spaceUnit,
                children: <Widget>[
                  OutlinedButton.icon(
                    onPressed: item.quantity > 0 ? onDecrement : null,
                    icon: const Icon(Icons.remove),
                    label: const Text('Use 1'),
                  ),
                  FilledButton.icon(
                    onPressed: onIncrement,
                    icon: const Icon(Icons.add),
                    label: const Text('Restock 1'),
                  ),
                  if (!item.isArchived)
                    TextButton.icon(
                      onPressed: onArchive,
                      icon: const Icon(Icons.archive_outlined),
                      label: const Text('Archive item'),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
