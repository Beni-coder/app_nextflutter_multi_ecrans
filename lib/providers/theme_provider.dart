import 'package:flutter/material.dart';

/// Manages the light/dark theme mode of the application.
///
/// Exposed via `provider` so that any widget can read or change the theme
/// without rebuilding the whole tree manually.
class ThemeProvider extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.system;

  ThemeMode get mode => _mode;

  set mode(ThemeMode value) {
    if (_mode == value) return;
    _mode = value;
    notifyListeners();
  }

  /// Convenience toggle between light and dark (ignores system mode).
  void toggle() {
    _mode = _mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
