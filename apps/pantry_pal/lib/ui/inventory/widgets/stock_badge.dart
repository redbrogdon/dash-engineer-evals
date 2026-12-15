import 'package:material_ui/material_ui.dart';

import '../../../models/pantry_item.dart';
import '../../core/themes/design_tokens.dart';

/// Compact status pill indicating stocked vs. low-stock status.
class StockBadge extends StatelessWidget {
  const StockBadge({super.key, required this.item});

  final PantryItem item;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final PantryTokens tokens = PantryTokens.of(context);
    final bool low = item.isLowStock;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: tokens.spaceUnit * 1.25,
        vertical: tokens.spaceUnit * 0.5,
      ),
      decoration: BoxDecoration(
        color: low ? scheme.errorContainer : scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(tokens.chipRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          ExcludeSemantics(
            child: Icon(
              low ? Icons.warning_amber_rounded : Icons.check_circle_outline,
              size: 16,
              color:
                  low ? scheme.onErrorContainer : scheme.onSecondaryContainer,
            ),
          ),
          SizedBox(width: tokens.spaceUnit * 0.5),
          Text(
            low ? 'Low (${item.coveragePercent}%)' : 'Stocked',
            style: theme.textTheme.labelMedium?.copyWith(
              color:
                  low ? scheme.onErrorContainer : scheme.onSecondaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
