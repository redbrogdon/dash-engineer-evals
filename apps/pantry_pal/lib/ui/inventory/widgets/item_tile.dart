import 'package:material_ui/material_ui.dart';

import '../../../models/pantry_item.dart';
import '../../core/themes/design_tokens.dart';
import '../../core/ui/app_card.dart';
import 'stock_badge.dart';

/// List row displaying a single [PantryItem] with +/- controls and detail tap.
class ItemTile extends StatelessWidget {
  const ItemTile({
    super.key,
    required this.item,
    required this.onOpenDetail,
    required this.onIncrement,
    required this.onDecrement,
  });

  final PantryItem item;
  final VoidCallback onOpenDetail;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final PantryTokens tokens = PantryTokens.of(context);

    return AppCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onOpenDetail,
        borderRadius: BorderRadius.circular(tokens.cardRadius),
        child: Padding(
          padding: EdgeInsets.all(tokens.spaceUnit * 1.5),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(item.name, style: theme.textTheme.titleMedium),
                    SizedBox(height: tokens.spaceUnit * 0.5),
                    Text(
                      '${item.quantity} / ${item.targetQuantity} ${item.unit} · ${item.category.label}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    SizedBox(height: tokens.spaceUnit),
                    StockBadge(item: item),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Decrease ${item.name}',
                onPressed: item.quantity > 0 ? onDecrement : null,
                icon: const Icon(Icons.remove_circle_outline),
              ),
              IconButton(
                tooltip: 'Increase ${item.name}',
                onPressed: onIncrement,
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
