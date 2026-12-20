
import 'package:flutter/material.dart';
class AppTheme {
  static ThemeData light = ThemeData(useMaterial3: true, brightness: Brightness.light, fontFamily: 'Cairo', colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0E7C5B)));
  static ThemeData dark = ThemeData(useMaterial3: true, brightness: Brightness.dark, fontFamily: 'Cairo', colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0E7C5B), brightness: Brightness.dark));
}
class AppColors {
  static const Color navy = Color(0xFF0B2C4A);
  static const Color green = Color(0xFF1B9A6B);
  static const Color yellow = Color(0xFFF2C94C);
}
