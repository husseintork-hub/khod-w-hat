
import 'package:flutter/material.dart';
/// دارك مود - المرحلة 3 - يتخزن اختيار المستخدم
class ThemeService extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.system;
  ThemeMode get mode => _mode;
  bool get isDark => _mode == ThemeMode.dark;
  void toggle() { _mode = _mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark; notifyListeners(); }
  void setMode(ThemeMode m) { _mode = m; notifyListeners(); }
}
