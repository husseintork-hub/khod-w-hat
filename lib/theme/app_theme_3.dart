
import 'package:flutter/material.dart';
class AppTheme {
  static ThemeData light = ThemeData(useMaterial3: true, brightness: Brightness.light, fontFamily: 'Cairo', colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0E7C5B)));
  static ThemeData dark = ThemeData(useMaterial3: true, brightness: Brightness.dark, fontFamily: 'Cairo', colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0E7C5B), brightness: Brightness.dark));
}
