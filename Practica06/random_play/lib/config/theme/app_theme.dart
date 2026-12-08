import 'package:flutter/material.dart';

class AppTheme {
  final Color seedColor;

  const AppTheme({
    this.seedColor = const Color(0xFF2563EB),
  });

  ThemeData getTheme() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: seedColor,
        scaffoldBackgroundColor: const Color(0xFF0A0A0D),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A0A0D),
          surfaceTintColor: Colors.transparent,
          centerTitle: false,
        ),
        drawerTheme: const DrawerThemeData(
          backgroundColor: Color(0xFF121218),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFF121218),
          indicatorColor: seedColor.withValues(alpha: 0.25),
        ),
      );
}