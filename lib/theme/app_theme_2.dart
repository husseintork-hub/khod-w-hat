
import 'package:flutter/material.dart';
// ألوان معتمدة - المرحلة 2
// أخضر #0E7C5B أساسي | أصفر #FFC107 طاقة ومميز | كحلي #122A3F عناوين
class AppColors {
  static const green = Color(0xFF0E7C5B);
  static const yellow = Color(0xFFFFC107);
  static const yellowLight = Color(0xFFFFD23F);
  static const navy = Color(0xFF122A3F);
  static const navyDark = Color(0xFF0F2233);
  static const cream = Color(0xFFFFF8E6);
  static const creamBg = Color(0xFFF7F5EE);
  static const navyCard = Color(0xFF1A344D);
}
class AppTheme {
  static ThemeData light = ThemeData(
    useMaterial3: true, brightness: Brightness.light, fontFamily: 'Cairo',
    scaffoldBackgroundColor: AppColors.creamBg,
    appBarTheme: const AppBarTheme(backgroundColor: AppColors.green, foregroundColor: Colors.white, centerTitle: true),
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green, brightness: Brightness.light),
    elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(backgroundColor: AppColors.green, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)))),
  );
  static ThemeData dark = ThemeData(
    useMaterial3: true, brightness: Brightness.dark, fontFamily: 'Cairo',
    scaffoldBackgroundColor: AppColors.navyDark,
    appBarTheme: const AppBarTheme(backgroundColor: AppColors.navy, foregroundColor: Colors.white, centerTitle: true),
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green, brightness: Brightness.dark),
    elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(backgroundColor: AppColors.green, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)))),
  );
}
