import 'package:flutter/material.dart';

class DandelionTheme {
  static const yellow = Color(0xFFF4C542);
  static const paleYellow = Color(0xFFFFEAB0);
  static const cream = Color(0xFFFFFBF2);
  static const ink = Color(0xFF302A20);
  static const muted = Color(0xFF756C5D);
  static const outline = Color(0xFFE8DDC7);
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    fontFamily: 'NotoSans',
    colorScheme: ColorScheme.fromSeed(seedColor: yellow, primary: ink, onPrimary: Colors.white, secondary: yellow, surface: cream, onSurface: ink),
    scaffoldBackgroundColor: cream,
    appBarTheme: const AppBarTheme(backgroundColor: cream, foregroundColor: ink, elevation: 0),
    cardTheme: CardThemeData(color: Colors.white, elevation: 0, margin: EdgeInsets.zero, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22), side: const BorderSide(color: outline))),
    inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: Colors.white, contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18), border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: outline)), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: outline)), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: yellow, width: 2))),
    elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(backgroundColor: yellow, foregroundColor: ink, elevation: 0, minimumSize: const Size(0, 54), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16))),
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(foregroundColor: ink, minimumSize: const Size(0, 52), side: const BorderSide(color: outline), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)))),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(backgroundColor: yellow, foregroundColor: ink),
    navigationBarTheme: const NavigationBarThemeData(backgroundColor: Colors.white, indicatorColor: paleYellow, elevation: 0),
    snackBarTheme: const SnackBarThemeData(backgroundColor: ink, contentTextStyle: TextStyle(color: Colors.white), behavior: SnackBarBehavior.floating),
  );
}