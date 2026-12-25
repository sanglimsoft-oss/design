import 'package:flutter/widgets.dart';

/// Spacing steps used between and inside elements.
abstract final class SlGap {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 16;
  static const double l = 24;
  static const double xl = 32;
}

/// Corners of tiles, panels and the dock.
const double slRadius = 16;
const BorderRadius slCorners = BorderRadius.all(Radius.circular(slRadius));

/// Smallest height of a button that carries an action.
const double controlHeight = 48;

/// The fixed colors of one brightness.
///
/// A chosen element swaps [ink] and [ground]. [accent] marks progress only, so
/// it never competes with the content of an app.
enum SlTone {
  dark(
    ground: Color(0xFF101113),
    panel: Color(0xFF1E2023),
    raised: Color(0xFF2A2D31),
    line: Color(0xFF34363B),
    ink: Color(0xFFECECEC),
    muted: Color(0xFF9A9DA3),
    accent: Color(0xFFC9B48A),
  ),
  light(
    ground: Color(0xFFF6F5F2),
    panel: Color(0xFFE9E7E2),
    raised: Color(0xFFDBD8D1),
    line: Color(0xFFCFCCC5),
    ink: Color(0xFF17181A),
    muted: Color(0xFF5C5E62),
    accent: Color(0xFF7A5F2A),
  );

  const SlTone({
    required this.ground,
    required this.panel,
    required this.raised,
    required this.line,
    required this.ink,
    required this.muted,
    required this.accent,
  });

  factory SlTone.of(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;

  final Color ground;
  final Color panel;
  final Color raised;
  final Color line;
  final Color ink;
  final Color muted;
  final Color accent;
}
