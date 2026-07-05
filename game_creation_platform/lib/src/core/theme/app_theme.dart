/// Game Creation Platform
/// Application ThemeData — applied once at the root MaterialApp.
library;

import 'package:flutter/material.dart';
import 'app_tokens.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get dark {
    const fontFamily = 'Nunito';

    final base = ThemeData.dark(useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: kColorBackground,
      colorScheme: const ColorScheme.dark(
        primary: kColorPrimary,
        onPrimary: kColorTextPrimary,
        secondary: kColorAccent,
        onSecondary: kColorTextPrimary,
        tertiary: kColorCompanion,
        surface: kColorSurface,
        onSurface: kColorTextPrimary,
        error: kColorError,
        onError: kColorTextPrimary,
      ),
      textTheme: _buildTextTheme(base.textTheme, fontFamily),
      primaryTextTheme: _buildTextTheme(base.primaryTextTheme, fontFamily),
      appBarTheme: const AppBarTheme(
        backgroundColor: kColorBackground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: kColorTextPrimary,
        ),
        iconTheme: IconThemeData(color: kColorTextPrimary),
      ),
      cardTheme: CardThemeData(
        color: kColorSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kRadiusMD),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kColorPrimary,
          foregroundColor: kColorTextPrimary,
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadiusLG),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: kSpaceLG,
            vertical: kSpaceMD,
          ),
          elevation: 0,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: kColorTextPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadiusMD),
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: kColorBorder,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: kColorSurfaceElevated,
        contentTextStyle: const TextStyle(
          fontFamily: fontFamily,
          color: kColorTextPrimary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kRadiusMD),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static TextTheme _buildTextTheme(TextTheme base, String fontFamily) {
    return base.copyWith(
      displayLarge: base.displayLarge?.copyWith(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w800,
        color: kColorTextPrimary,
      ),
      displayMedium: base.displayMedium?.copyWith(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w800,
        color: kColorTextPrimary,
      ),
      displaySmall: base.displaySmall?.copyWith(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w700,
        color: kColorTextPrimary,
      ),
      headlineLarge: base.headlineLarge?.copyWith(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w700,
        color: kColorTextPrimary,
      ),
      headlineMedium: base.headlineMedium?.copyWith(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w700,
        color: kColorTextPrimary,
      ),
      headlineSmall: base.headlineSmall?.copyWith(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w600,
        color: kColorTextPrimary,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w700,
        color: kColorTextPrimary,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w600,
        color: kColorTextPrimary,
      ),
      titleSmall: base.titleSmall?.copyWith(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w600,
        color: kColorTextSecondary,
      ),
      bodyLarge: base.bodyLarge?.copyWith(
        fontFamily: fontFamily,
        color: kColorTextPrimary,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        fontFamily: fontFamily,
        color: kColorTextSecondary,
      ),
      bodySmall: base.bodySmall?.copyWith(
        fontFamily: fontFamily,
        color: kColorTextMuted,
      ),
      labelLarge: base.labelLarge?.copyWith(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w700,
        color: kColorTextPrimary,
      ),
    );
  }
}
