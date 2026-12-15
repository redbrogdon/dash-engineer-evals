import 'package:material_ui/material_ui.dart';

import '../themes/design_tokens.dart';

/// Outlined surface container using theme tokens and WCAG-compliant borders.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final PantryTokens tokens = PantryTokens.of(context);
    return Card(
      elevation: 0,
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(tokens.cardRadius),
        side: BorderSide(color: scheme.outline),
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.all(tokens.spaceUnit * 2),
        child: child,
      ),
    );
  }
}
