import 'package:app_multi_ecrans_avec_navigation/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ThemeProvider', () {
    test('defaults to the system theme mode', () {
      expect(ThemeProvider().mode, ThemeMode.system);
    });

    test('set mode updates the value and notifies listeners', () {
      final provider = ThemeProvider();
      var notifications = 0;
      provider.addListener(() => notifications++);

      provider.mode = ThemeMode.dark;
      expect(provider.mode, ThemeMode.dark);
      expect(notifications, 1);
    });

    test('set mode does not notify when the value is unchanged', () {
      final provider = ThemeProvider()..mode = ThemeMode.light;
      var notifications = 0;
      provider.addListener(() => notifications++);

      provider.mode = ThemeMode.light; // same value
      expect(notifications, 0);
    });

    test('toggle switches between light and dark', () {
      final provider = ThemeProvider();
      var notifications = 0;
      provider.addListener(() => notifications++);

      // system -> dark
      provider.toggle();
      expect(provider.mode, ThemeMode.dark);
      expect(notifications, 1);

      // dark -> light
      provider.toggle();
      expect(provider.mode, ThemeMode.light);
      expect(notifications, 2);

      // light -> dark
      provider.toggle();
      expect(provider.mode, ThemeMode.dark);
      expect(notifications, 3);
    });
  });
}
