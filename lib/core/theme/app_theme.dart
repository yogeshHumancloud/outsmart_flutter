import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppThemeData {
  final ThemeData lightTheme;
  final ThemeData darkTheme;
  final ThemeMode themeMode;

  const AppThemeData({
    required this.lightTheme,
    required this.darkTheme,
    this.themeMode = ThemeMode.system,
  });
}

// Temporary provider - should be implemented properly later
final appThemeProvider = Provider<AppThemeData>((ref) {
  return AppThemeData(
    lightTheme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      useMaterial3: true,
    ),
    darkTheme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        brightness: Brightness.dark,
      ),
      useMaterial3: true,
    ),
  );
});
