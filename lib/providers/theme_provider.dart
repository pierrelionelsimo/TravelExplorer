import 'package:flutter/material.dart';

/// Centralise le mode de thème (clair / sombre / système) pour toute
/// l'application. Exposé via `provider` afin que n'importe quel écran
/// (typiquement l'écran Réglages) puisse le lire ou le modifier.
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void toggleDark(bool enableDark) {
    setThemeMode(enableDark ? ThemeMode.dark : ThemeMode.light);
  }
}
