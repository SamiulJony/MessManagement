import 'package:flutter/material.dart';

/// Centralised colours + light/dark theme — same pattern as the Dealer app.
class ColorCommonWidget {
  /// Single source of truth for the active brightness. Set synchronously by
  /// DashboardManuController (toggle/onInit) and in main() at startup, BEFORE
  /// the rebuild — so every getter below returns the right colour deterministically,
  /// without depending on Get.isDarkMode / Theme resolution timing.
  static bool isDark = false;

  // ---- Theme-aware semantic colours ----
  Color get pageBackgroundColor =>
      isDark ? const Color(0xFF121212) : const Color(0xFFF4F6F8);

  Color get surfaceColor => isDark ? const Color(0xFF1E1E1E) : Colors.white;

  Color get primaryTextColor => isDark ? Colors.white : Colors.black;

  Color get secondaryTextColor =>
      isDark ? Colors.white70 : const Color(0xff2F2F31);

  Color get surfaceAltColor =>
      isDark ? const Color(0xFF262626) : const Color(0xFFF5F5F5);

  Color get cardShadowColor =>
      isDark ? Colors.black54 : const Color(0x1F000000);

  Color get dividerColorTheme => isDark ? Colors.white24 : Colors.black12;

  // ---- Brand palette (Mess Management = teal/green) ----
  static const Color colorPrimaryStatic = Color(0xff00897B);
  Color colorPrimary = colorPrimaryStatic;
  Color colorPrimaryDeep = const Color(0xff00695C);
  Color colorSplashScreen = const Color(0xff00897B);
  Color colorWhite = Colors.white;
  Color colorBlack = Colors.black;
  Color colorBlue = const Color(0xFF3892F3);
  Color colorWarning = const Color(0xFFFFF2E3);
  Color colorError = const Color(0xFFFFEBE7);
  Color colorSuccess = const Color(0xFFE6F7EF);
  Color colorInfo = const Color(0xFFF0F6FF);
  Color colorLightBlack = const Color(0xff2F2F31);
  Color warningColor = const Color(0xffff0f0f);
  Color colorBorder = const Color(0xff000000);
  Color iconColorWhite = Colors.white;
  Color colorsTransparent = Colors.transparent;
  Color colorShadow = Colors.grey.withOpacity(0.5);
  Color colorGreen = const Color(0xff008577);
  Color colorRedN = const Color.fromARGB(255, 229, 115, 115);
  Color colorOrange = const Color(0xffF27F1B);
  Color colorAmber = const Color(0xffF6A609);

  // 🌞 Light Theme — green brand primary on a clean light background.
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: colorPrimaryStatic,
      brightness: Brightness.light,
    ).copyWith(
      primary: colorPrimaryStatic,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: const Color(0xFFF4F6F8),
    primaryColor: colorPrimaryStatic,
    appBarTheme: const AppBarTheme(
      backgroundColor: colorPrimaryStatic,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: colorPrimaryStatic,
      unselectedItemColor: Colors.black54,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: colorPrimaryStatic,
      foregroundColor: Colors.white,
    ),
    hintColor: Colors.black87,
    shadowColor: Colors.white,
    canvasColor: Colors.white,
    cardColor: Colors.white,
    iconTheme: const IconThemeData(color: Colors.black87),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.black),
      bodyMedium: TextStyle(color: Colors.black87),
    ),
  );

  // 🌙 Dark Theme
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: colorPrimaryStatic,
      brightness: Brightness.dark,
    ).copyWith(primary: colorPrimaryStatic),
    scaffoldBackgroundColor: const Color(0xFF121212),
    primaryColor: colorPrimaryStatic,
    hintColor: Colors.white,
    shadowColor: Colors.black87,
    canvasColor: Colors.black87,
    cardColor: const Color(0xFF1E1E1E),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1E1E1E),
      selectedItemColor: Color(0xFF4DB6AC),
      unselectedItemColor: Colors.white70,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E1E1E),
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 2,
      iconTheme: IconThemeData(color: Colors.white),
    ),
    iconTheme: const IconThemeData(color: Colors.white),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.white70),
    ),
  );
}
