import 'package:flutter/material.dart';

import 'tokens.dart';

/// The colors every app shares. `primary` is the ink itself, and `tertiary`
/// is the one accent.
ColorScheme sanglimScheme(Brightness brightness) {
  final t = SlTone.of(brightness);
  return ColorScheme.fromSeed(
    seedColor: const Color(0xFF808080),
    brightness: brightness,
    dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
  ).copyWith(
    primary: t.ink,
    onPrimary: t.ground,
    primaryContainer: t.raised,
    onPrimaryContainer: t.ink,
    secondary: t.muted,
    onSecondary: t.ground,
    secondaryContainer: t.ink,
    onSecondaryContainer: t.ground,
    tertiary: t.accent,
    onTertiary: t.ground,
    surface: t.ground,
    onSurface: t.ink,
    onSurfaceVariant: t.muted,
    surfaceContainerLowest: t.ground,
    surfaceContainerLow: t.panel,
    surfaceContainer: t.panel,
    surfaceContainerHigh: t.panel,
    surfaceContainerHighest: t.raised,
    outline: t.muted,
    outlineVariant: t.line,
    inverseSurface: t.ink,
    onInverseSurface: t.ground,
    inversePrimary: t.raised,
  );
}

/// The theme every app uses.
ThemeData sanglimTheme(Brightness brightness) {
  final c = sanglimScheme(brightness);
  const shape = RoundedRectangleBorder(borderRadius: slCorners);
  const pill = StadiumBorder();
  const button = ButtonStyle(
    shape: WidgetStatePropertyAll(pill),
    minimumSize: WidgetStatePropertyAll(Size(64, controlHeight)),
    elevation: WidgetStatePropertyAll(0),
  );
  final base = ThemeData(colorScheme: c);
  return base.copyWith(
    appBarTheme: AppBarTheme(
      centerTitle: false,
      backgroundColor: c.surface,
      foregroundColor: c.onSurface,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      titleTextStyle: base.textTheme.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: c.onSurface,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: c.surfaceContainer,
      showDragHandle: true,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: c.surfaceContainer,
      shape: shape,
      clipBehavior: Clip.antiAlias,
    ),
    chipTheme: ChipThemeData(
      shape: pill,
      showCheckmark: false,
      side: BorderSide(color: c.outlineVariant),
      backgroundColor: c.surface,
      selectedColor: c.primary,
      labelStyle: base.textTheme.labelLarge?.copyWith(
        color: WidgetStateColor.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? c.onPrimary : c.onSurface,
        ),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: c.surfaceContainer,
      shape: shape,
    ),
    dividerTheme: DividerThemeData(
      color: c.outlineVariant,
      thickness: 1,
      space: 1,
    ),
    elevatedButtonTheme: const ElevatedButtonThemeData(style: button),
    filledButtonTheme: const FilledButtonThemeData(style: button),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      elevation: 0,
      focusElevation: 0,
      hoverElevation: 0,
      highlightElevation: 0,
      backgroundColor: c.primary,
      foregroundColor: c.onPrimary,
      shape: pill,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: slCorners),
    ),
    navigationBarTheme: NavigationBarThemeData(
      elevation: 0,
      backgroundColor: c.surface,
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: button.copyWith(
        side: WidgetStatePropertyAll(BorderSide(color: c.outlineVariant)),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: c.surfaceContainerHighest,
      elevation: 0,
      shape: shape,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: c.tertiary,
      linearTrackColor: c.surfaceContainerHighest,
      circularTrackColor: c.surfaceContainerHighest,
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        side: WidgetStatePropertyAll(BorderSide(color: c.outlineVariant)),
      ),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: c.primary,
      inactiveTrackColor: c.surfaceContainerHighest,
      thumbColor: c.primary,
      trackHeight: 4,
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: shape,
    ),
  );
}
