3.<p>Create `lib/app_theme.dart` that returns a `ThemeData` using `ColorScheme.fromSeed(seedColor: ...)` in your fest's colour, an `appBarTheme`, and an 
`elevatedButtonTheme`with rounded 12-pixel corners. Apply it through `MaterialApp(theme: ...)` in 'fest_hub'. Hint: Use `ElevatedButtonThemeData
(style: ElevatedButton.styleFrom(...))`. Constraint: No screen may set its own colours or button styles; everything comes from the theme.</p>


import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,

      // Main fest colour
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepPurple,
      ),

      // AppBar styling
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      ),

      // ElevatedButton styling
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}


