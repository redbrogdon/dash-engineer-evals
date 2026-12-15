import 'package:material_ui/material_ui.dart';

/// Shared spacing and corner radius tokens for Pantry Pal.
final class PantryTokens extends ThemeExtension<PantryTokens> {
  const PantryTokens({
    this.spaceUnit = 8.0,
    this.cardRadius = 12.0,
    this.chipRadius = 8.0,
  });

  final double spaceUnit;
  final double cardRadius;
  final double chipRadius;

  static PantryTokens of(BuildContext context) {
    return Theme.of(context).extension<PantryTokens>() ?? const PantryTokens();
  }

  @override
  PantryTokens copyWith({
    double? spaceUnit,
    double? cardRadius,
    double? chipRadius,
  }) {
    return PantryTokens(
      spaceUnit: spaceUnit ?? this.spaceUnit,
      cardRadius: cardRadius ?? this.cardRadius,
      chipRadius: chipRadius ?? this.chipRadius,
    );
  }

  @override
  PantryTokens lerp(ThemeExtension<PantryTokens>? other, double t) {
    if (other is! PantryTokens) {
      return this;
    }
    return PantryTokens(
      spaceUnit: spaceUnit + (other.spaceUnit - spaceUnit) * t,
      cardRadius: cardRadius + (other.cardRadius - cardRadius) * t,
      chipRadius: chipRadius + (other.chipRadius - chipRadius) * t,
    );
  }
}
