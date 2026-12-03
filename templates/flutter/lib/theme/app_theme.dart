import '{{material}}';

import '#/constants/tokens.dart';

/// Maps the brand palette onto Material's colour roles, for light and dark mode.
/// Author: {{author}}
abstract final class AppTheme {
  static final light = _build(lightPalette, Brightness.light);
  static final dark = _build(darkPalette, Brightness.dark);

  static ThemeData _build(Palette palette, Brightness brightness) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: palette.primary,
          brightness: brightness,
        ).copyWith(
          primary: palette.primary,
          onPrimary: palette.primaryForeground,
          surface: palette.background,
          onSurface: palette.foreground,
          surfaceContainerHighest: palette.muted,
          onSurfaceVariant: palette.mutedForeground,
          outlineVariant: palette.border,
        );
    return ThemeData(colorScheme: scheme);
  }
}
