import 'package:flutter/painting.dart';

// Brand tokens. Widgets read colours from the theme and sizes from here, never raw values.
class Palette {
  const Palette({
    required this.background,
    required this.foreground,
    required this.primary,
    required this.primaryForeground,
    required this.muted,
    required this.mutedForeground,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final Color primary;
  final Color primaryForeground;
  final Color muted;
  final Color mutedForeground;
  final Color border;
}

const lightPalette = Palette(
  background: Color(0xFFFFFFFF),
  foreground: Color(0xFF171717),
  primary: Color({{primaryDart}}),
  primaryForeground: Color({{primaryForegroundDart}}),
  muted: Color(0xFFF4F4F5),
  mutedForeground: Color(0xFF71717A),
  border: Color(0xFFE4E4E7),
);

const darkPalette = Palette(
  background: Color(0xFF0A0A0A),
  foreground: Color(0xFFFAFAFA),
  primary: Color({{primaryDarkDart}}),
  primaryForeground: Color({{primaryForegroundDarkDart}}),
  muted: Color(0xFF27272A),
  mutedForeground: Color(0xFFA1A1AA),
  border: Color(0xFF3F3F46),
);

abstract final class Spacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

abstract final class Radii {
  static const double md = 8;
  static const double lg = 12;
}
