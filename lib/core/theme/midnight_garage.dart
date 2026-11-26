import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

abstract final class GarageTheme {
  static const space = 20.0;
  static const radius = 22.0;
  static const short = Duration(milliseconds: 170);
  static const standard = Duration(milliseconds: 280);
  static const numbers = [FontFeature.tabularFigures()];

  static Duration motion(
    BuildContext context, [
    Duration duration = standard,
  ]) => MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;

  static ThemeData build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final background = Color(dark ? 0xFF101714 : 0xFFF4F6F1);
    final surface = Color(dark ? 0xFF1E2924 : 0xFFFFFFFF);
    final accent = Color(dark ? 0xFFBDFF70 : 0xFF326B28);
    final foreground = Color(dark ? 0xFFF4F7F5 : 0xFF152019);
    final muted = Color(dark ? 0xFFAAB8B0 : 0xFF637167);
    final outline = Color(dark ? 0xFF34443A : 0xFFDDE5DC);
    final scheme =
        ColorScheme.fromSeed(
          seedColor: accent,
          brightness: brightness,
        ).copyWith(
          primary: accent,
          onPrimary: dark ? const Color(0xFF183100) : Colors.white,
          secondary: Color(dark ? 0xFF8ACB57 : 0xFF74A94A),
          surface: surface,
          onSurface: foreground,
          onSurfaceVariant: muted,
          surfaceContainer: Color(dark ? 0xFF151E19 : 0xFFEBF0E8),
          surfaceContainerHigh: Color(dark ? 0xFF29382F : 0xFFE7EEE3),
          outline: outline,
          outlineVariant: outline,
          error: Color(dark ? 0xFFFF6B6B : 0xFFA42626),
        );
    final base = ThemeData(
      colorScheme: scheme,
      brightness: brightness,
      fontFamily: 'Manrope',
      fontFamilyFallback: const ['Noto Sans Malayalam'],
      scaffoldBackgroundColor: background,
      useMaterial3: true,
      visualDensity: VisualDensity.standard,
    );
    const fieldBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(15)),
    );
    final overlay = dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;
    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displaySmall: base.textTheme.displaySmall?.copyWith(
          fontSize: 40,
          fontWeight: FontWeight.w800,
          height: 1.10,
          letterSpacing: -1.4,
        ),
        headlineMedium: base.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w800,
          letterSpacing: -.8,
        ),
        headlineSmall: base.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w800,
          letterSpacing: -.5,
        ),
        titleLarge: base.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
        ),
        titleMedium: base.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: foreground,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        systemOverlayStyle: overlay,
      ),
      cardTheme: CardThemeData(
        color: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: outline),
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 50),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(14)),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: surface,
        border: fieldBorder,
        enabledBorder: fieldBorder.copyWith(
          borderSide: BorderSide(color: outline),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 16,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(showDragHandle: true),
      dividerTheme: DividerThemeData(color: outline),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
