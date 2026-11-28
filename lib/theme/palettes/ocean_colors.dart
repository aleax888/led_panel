import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'app_status_colors.dart';

class OceanColors implements AppColors {
  const OceanColors();

  static const _foam = Color(0xFFF9FAFB);
  static const _aqua = Color(0xFF7DE2DF);
  static const _turquoise = Color(0xFF35ACBE);
  static const _navy = Color(0xFF1A1D2E);
  static const _deepTeal = Color(0xFF006476);

  static final _light = _build(Brightness.light);
  static final _dark = _build(Brightness.dark);

  @override
  AppColorVariant get light => _light;

  @override
  AppColorVariant get dark => _dark;

  static AppColorVariant _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: _turquoise,
      brightness: brightness,
      primary: isDark ? _aqua : _deepTeal,
      onPrimary: isDark ? _navy : _foam,
      primaryContainer: isDark ? _turquoise : _aqua,
      onPrimaryContainer: _navy,
      secondary: isDark ? _turquoise : const Color(0xFF206B69),
      onSecondary: isDark ? _navy : _foam,
      secondaryContainer: isDark ? const Color(0xFF16454E) : _turquoise,
      onSecondaryContainer: isDark ? _aqua : _navy,
      surface: isDark ? const Color(0xFF222639) : Colors.white,
      onSurface: isDark ? _foam : _navy,
      surfaceContainerLowest: isDark ? _navy : Colors.white,
      surfaceContainerLow: isDark ? const Color(0xFF262B3F) : _foam,
      surfaceContainer: isDark
          ? const Color(0xFF2A3044)
          : const Color(0xFFF0F5F6),
      surfaceContainerHigh: isDark
          ? const Color(0xFF30384C)
          : const Color(0xFFE8F1F2),
      surfaceContainerHighest: isDark
          ? const Color(0xFF374154)
          : const Color(0xFFDDEBED),
      inverseSurface: isDark ? _foam : _navy,
      onInverseSurface: isDark ? _navy : _foam,
      inversePrimary: isDark ? _deepTeal : _aqua,
      surfaceTint: isDark ? _aqua : _deepTeal,
    );
    return AppColorVariant(
      scheme: scheme,
      scaffoldBackground: isDark ? _navy : _foam,
      inputFill: scheme.surfaceContainerLow,
      disabledBackground: scheme.surfaceContainerHighest,
      disabledForeground: scheme.onSurfaceVariant,
      textAction: scheme.primary,
      status: AppStatusColors(
        success: isDark ? const Color(0xFF95D5AA) : const Color(0xFF21653F),
        onSuccess: isDark ? const Color(0xFF00391D) : Colors.white,
        warning: isDark ? const Color(0xFFF1C269) : const Color(0xFF785500),
        onWarning: isDark ? const Color(0xFF402D00) : Colors.white,
        info: scheme.primaryContainer,
        onInfo: scheme.onPrimaryContainer,
      ),
    );
  }
}
