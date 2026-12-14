import 'package:material_ui/material_ui.dart';

/// Host-owned theme for the reference application.
abstract final class AppTheme {
  /// The light Material 3 theme used by the host.
  static ThemeData get light => ThemeData(colorSchemeSeed: const Color(0xFF1E56A0), useMaterial3: true);

  /// The dark Material 3 theme used when the system requests it.
  static ThemeData get dark => ThemeData(
    colorSchemeSeed: const Color(0xFF1E56A0),
    brightness: Brightness.dark,
    useMaterial3: true,
  );
}
