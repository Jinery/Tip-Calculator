/// Theme management provider for the Tip Calculator application
///
/// Provides light and dark theme configurations following Material Design 3
/// with custom color schemes and component theming. Supports system theme
/// detection and dynamic theme switching.
///
/// {@category Providers}
/// {@category Theming}
/// {@category Design}
import 'package:flutter/material.dart';

/// Light theme configuration for daytime usage
///
/// Features:
/// - Blue-based color scheme
/// - High contrast for readability
/// - Material Design 3 compliant
final lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.blue,
  colorScheme: ColorScheme.fromSeed( // MD3 color scheme with blue seed color.
      seedColor: Colors.blue,
      brightness: Brightness.light,
      primary: Colors.blue,
      onPrimary: Colors.white
  ),
  appBarTheme: const AppBarTheme( // Custom app bar styling.
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white
  ),
  elevatedButtonTheme: ElevatedButtonThemeData( // Consistent button theming.
      style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white
      )
  ),
);

/// Dark theme configuration for nighttime usage
///
/// Features:
/// - Teal-based color scheme
/// - Eye-friendly dark tones
/// - Material Design 3 compliant
final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Color(0xFF0065B8),
  colorScheme: ColorScheme.fromSeed( // MD3 color scheme with teal seed color.
      seedColor: Color(0xFF0065B8),
      brightness: Brightness.dark,
      primary: Color(0xFF0065B8),
      onPrimary: Colors.white
  ),
  appBarTheme: const AppBarTheme( // Dark mode app bar with teal accent.
      backgroundColor: Color(0xFF0065B8),
      foregroundColor: Colors.white
  ),
  elevatedButtonTheme: ElevatedButtonThemeData( // Dark mode button theming.
      style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF0065B8),
          foregroundColor: Colors.black
      )
  ),
);

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system; // Current theme mode with system default as initial value.

  /// Gets the current theme mode
  ///
  /// Returns [ThemeMode] representing current theme preference:
  /// - [ThemeMode.light] for light theme
  /// - [ThemeMode.dark] for dark theme
  /// - [ThemeMode.system] for system preference
  ThemeMode get themeMode => _themeMode;

  /// Switches the application theme to the specified mode
  ///
  /// [mode] - the new theme mode to apply. Valid values:
  /// - [ThemeMode.light] - force light theme
  /// - [ThemeMode.dark] - force dark theme
  /// - [ThemeMode.system] - follow system theme
  ///
  /// Triggers widget rebuild by notifying all listeners
  void ToggleTheme(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners(); // Notify dependent widgets to rebuild.
  }

  /// Gets the appropriate theme data based on current theme mode
  ///
  /// Returns [ThemeData] for the current effective theme:
  /// - Light theme when in light mode or system prefers light
  /// - Dark theme when in dark mode or system prefers dark
  ///
  /// Note: System theme resolution depends on platform settings
  ThemeData getCurrentTheme(BuildContext context) {
    switch (_themeMode) {
      case ThemeMode.light:
        return lightTheme;
      case ThemeMode.dark:
        return darkTheme;
      default:
        final brightness = MediaQuery.of(context).platformBrightness;
        return brightness == Brightness.dark ? darkTheme : lightTheme;
    }
  }
}