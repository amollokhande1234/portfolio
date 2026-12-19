// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

abstract final class Space {
  static const xs = 8.0;
  static const sm = 16.0;
  static const md = 24.0;
  static const lg = 32.0;
  static const xl = 48.0;
}

abstract final class SiteTheme {
  static ThemeData light() => _theme(
    Brightness.light,
    const Color(0xfff8f5ee),
    const Color(0xff262821),
    const Color(0xff476441),
    const Color(0xff606459),
    const Color(0xffd8d7cd),
  );
  static ThemeData dark() => _theme(
    Brightness.dark,
    const Color(0xff1c211c),
    const Color(0xffeeeae0),
    const Color(0xffb1d5a2),
    const Color(0xffb5b9aa),
    const Color(0xff444b41),
  );

  static ThemeData _theme(
    Brightness brightness,
    Color background,
    Color foreground,
    Color accent,
    Color muted,
    Color rule,
  ) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: accent,
          brightness: brightness,
        ).copyWith(
          surface: background,
          onSurface: foreground,
          primary: accent,
          onSurfaceVariant: muted,
          outline: rule,
        );
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      fontFamily: 'Inter',
    );
    final text = base.textTheme;
    TextStyle heading(double size, FontWeight weight) => TextStyle(
      fontFamily: 'Fraunces',
      fontSize: size,
      fontWeight: weight,
      letterSpacing: -size * .035,
      height: 1.18,
      color: foreground,
    );
    return base.copyWith(
      textTheme: text.copyWith(
        displayLarge: heading(56, FontWeight.w500),
        displayMedium: heading(42, FontWeight.w500),
        headlineLarge: heading(36, FontWeight.w500),
        headlineMedium: heading(28, FontWeight.w500),
        headlineSmall: heading(23, FontWeight.w500),
        bodyLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 18,
          height: 1.7,
          color: foreground,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Inter',
          fontSize: 15,
          height: 1.6,
          color: muted,
        ),
        labelLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 15,
          height: 1.5,
          color: foreground,
        ),
      ),
      dividerColor: rule,
      dividerTheme: DividerThemeData(color: rule, thickness: 1, space: 1),
      splashFactory: NoSplash.splashFactory,
    );
  }
}
