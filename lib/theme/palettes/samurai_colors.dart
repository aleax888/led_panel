import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'app_status_colors.dart';

class SamuraiColors implements AppColors {
  const SamuraiColors();

  static const _sand = Color(0xFFE9D9CA);
  static const _slate = Color(0xFF4D6080);
  static const _orange = Color(0xFFF4721E);
  static const _ink = Color(0xFF1A1A1A);
  static const _paper = Color(0xFFFBF4ED);
  static const _paleBlue = Color(0xFFC1D2ED);

  static final _light = _build(Brightness.light);
  static final _dark = _build(Brightness.dark);

  @override
  AppColorVariant get light => _light;

  @override
  AppColorVariant get dark => _dark;

  static AppColorVariant _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: _slate,
      brightness: brightness,
      primary: isDark ? _orange : _slate,
      onPrimary: isDark ? _ink : Colors.white,
      primaryContainer: isDark ? _slate : _orange,
      onPrimaryContainer: isDark ? _paper : _ink,
      secondary: isDark ? _paleBlue : const Color(0xFF94400C),
      onSecondary: isDark ? _ink : Colors.white,
      secondaryContainer: isDark ? const Color(0xFF333F53) : _sand,
      onSecondaryContainer: isDark ? _paleBlue : _ink,
      surface: isDark ? const Color(0xFF252525) : _paper,
      onSurface: isDark ? _sand : _ink,
      onSurfaceVariant: isDark
          ? const Color(0xFFCBC1B9)
          : const Color(0xFF514941),
      surfaceContainerLowest: isDark ? _ink : Colors.white,
      surfaceContainerLow: isDark
          ? const Color(0xFF292929)
          : const Color(0xFFF5ECE3),
      surfaceContainer: isDark
          ? const Color(0xFF2E2E30)
          : const Color(0xFFF1E4D8),
      surfaceContainerHigh: isDark ? const Color(0xFF353539) : _sand,
      surfaceContainerHighest: isDark
          ? const Color(0xFF3C3C41)
          : const Color(0xFFE0CEBD),
      inverseSurface: isDark ? _sand : _ink,
      onInverseSurface: isDark ? _ink : _sand,
      inversePrimary: isDark ? _slate : _orange,
      surfaceTint: isDark ? _orange : _slate,
    );
    return AppColorVariant(
      scheme: scheme,
      scaffoldBackground: isDark ? _ink : _sand,
      inputFill: scheme.surfaceContainerLow,
      disabledBackground: scheme.surfaceContainerHighest,
      disabledForeground: scheme.onSurfaceVariant,
      textAction: scheme.primary,
      status: AppStatusColors(
        success: isDark ? const Color(0xFFADCCA9) : const Color(0xFF3E6140),
        onSuccess: isDark ? _ink : Colors.white,
        warning: _orange,
        onWarning: _ink,
        info: _slate,
        onInfo: _paper,
      ),
    );
  }
}
