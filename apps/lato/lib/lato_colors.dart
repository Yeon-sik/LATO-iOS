import 'package:flutter/material.dart';

/// Lato colours that have no Material role.
///
/// The bedtime yellow lives here instead of `ColorScheme.secondaryContainer`
/// because Material 3 paints navigation indicators and selected chips with
/// that role, which would spread the bedtime colour across the app.
@immutable
class LatoColors extends ThemeExtension<LatoColors> {
  const LatoColors({required this.bedtime, required this.onBedtime});

  static const standard = LatoColors(
    bedtime: Color(0xFFF5D96C),
    onBedtime: Color(0xFF2A2003),
  );

  /// Fill for the bedtime recording action only.
  final Color bedtime;
  final Color onBedtime;

  static LatoColors of(BuildContext context) =>
      Theme.of(context).extension<LatoColors>() ?? standard;

  @override
  LatoColors copyWith({Color? bedtime, Color? onBedtime}) => LatoColors(
    bedtime: bedtime ?? this.bedtime,
    onBedtime: onBedtime ?? this.onBedtime,
  );

  @override
  LatoColors lerp(LatoColors? other, double t) {
    if (other == null) return this;
    return LatoColors(
      bedtime: Color.lerp(bedtime, other.bedtime, t)!,
      onBedtime: Color.lerp(onBedtime, other.onBedtime, t)!,
    );
  }
}
