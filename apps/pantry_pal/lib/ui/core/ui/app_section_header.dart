import 'package:material_ui/material_ui.dart';

import '../themes/design_tokens.dart';

/// Semantic section heading used across Pantry Pal tabs.
class AppSectionHeader extends StatelessWidget {
  const AppSectionHeader({
    super.key,
    required this.title,
    this.trailing,
  });

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final PantryTokens tokens = PantryTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: tokens.spaceUnit),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Semantics(
              header: true,
              child: Text(title, style: theme.textTheme.titleMedium),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
