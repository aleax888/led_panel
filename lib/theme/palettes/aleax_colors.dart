import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'app_status_colors.dart';

class AleaxColors implements AppColors {
  const AleaxColors();

  static const _ink = Color(0xFF1E202C);
  static const _purple = Color(0xFF693B93);
  static const _violet = Color(0xFF763CAC);
  static const _green = Color(0xFF3EA868);
  static const _mint = Color(0xFF00E5A0);

  static final _light = _build(Brightness.light);
  static final _dark = _build(Brightness.dark);

  @override
  AppColorVariant get light => _light;

  @override
  AppColorVariant get dark => _dark;

  static AppColorVariant _build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: _purple,
      brightness: brightness,
      primary: dark ? _mint : _purple,
      onPrimary: dark ? _ink : Colors.white,
      primaryContainer: dark ? _purple : _mint,
      onPrimaryContainer: dark ? Colors.white : _ink,
      secondary: dark ? const Color(0xFFDAB8FF) : _violet,
      onSecondary: dark ? _ink : Colors.white,
      secondaryContainer: _violet,
      onSecondaryContainer: Colors.white,
      tertiaryContainer: _green,
      onTertiaryContainer: _ink,
      surface: dark ? const Color(0xFF282936) : Colors.white,
      onSurface: dark ? const Color(0xFFF2EDF9) : _ink,
    );
    return AppColorVariant(
      scheme: scheme,
      scaffoldBackground: dark ? _ink : const Color(0xFFF6F3FA),
      inputFill: scheme.surfaceContainerLow,
      disabledBackground: scheme.surfaceContainerHighest,
      disabledForeground: scheme.onSurfaceVariant,
      textAction: scheme.primary,
      status: AppStatusColors(
        success: _green,
        onSuccess: _ink,
        warning: const Color(0xFFFFCC80),
        onWarning: _ink,
        info: _violet,
        onInfo: Colors.white,
      ),
    );
  }
}
