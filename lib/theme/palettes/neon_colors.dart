import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'app_status_colors.dart';

class NeonColors implements AppColors {
  const NeonColors();

  static const _charcoal = Color(0xFF191917);
  static const _lime = Color(0xFFD6FF41);
  static const _silver = Color(0xFFC0C2B7);
  static const _chalk = Color(0xFFF6F7F1);
  static const _olive = Color(0xFF506400);

  static final _light = _build(Brightness.light);
  static final _dark = _build(Brightness.dark);

  @override
  AppColorVariant get light => _light;

  @override
  AppColorVariant get dark => _dark;

  static AppColorVariant _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: _lime,
      brightness: brightness,
      primary: isDark ? _lime : _olive,
      onPrimary: isDark ? _charcoal : Colors.white,
      primaryContainer: isDark ? const Color(0xFF384317) : _lime,
      onPrimaryContainer: isDark ? _lime : _charcoal,
      secondary: isDark ? _silver : const Color(0xFF56594F),
      onSecondary: isDark ? _charcoal : Colors.white,
      secondaryContainer: isDark ? const Color(0xFF393B34) : _silver,
      onSecondaryContainer: isDark ? _chalk : _charcoal,
      surface: isDark ? const Color(0xFF222320) : Colors.white,
      onSurface: isDark ? _chalk : _charcoal,
      onSurfaceVariant: isDark ? _silver : const Color(0xFF505349),
      surfaceContainerLowest: isDark ? _charcoal : Colors.white,
      surfaceContainerLow: isDark ? const Color(0xFF272823) : _chalk,
      surfaceContainer: isDark
          ? const Color(0xFF2C2D28)
          : const Color(0xFFEDEFE6),
      surfaceContainerHigh: isDark
          ? const Color(0xFF32332E)
          : const Color(0xFFE5E7DE),
      surfaceContainerHighest: isDark
          ? const Color(0xFF393A34)
          : const Color(0xFFDCDED4),
      outlineVariant: isDark ? const Color(0xFF494B43) : _silver,
      inverseSurface: isDark ? _chalk : _charcoal,
      onInverseSurface: isDark ? _charcoal : _chalk,
      inversePrimary: isDark ? _olive : _lime,
      surfaceTint: isDark ? _lime : _olive,
    );
    return AppColorVariant(
      scheme: scheme,
      scaffoldBackground: isDark ? _charcoal : _chalk,
      inputFill: scheme.surfaceContainerLow,
      disabledBackground: scheme.surfaceContainerHighest,
      disabledForeground: scheme.onSurfaceVariant,
      textAction: scheme.primary,
      status: AppStatusColors(
        success: isDark ? const Color(0xFFA3D9A1) : const Color(0xFF346738),
        onSuccess: isDark ? _charcoal : Colors.white,
        warning: isDark ? const Color(0xFFF2C66D) : const Color(0xFF765400),
        onWarning: isDark ? _charcoal : Colors.white,
        info: scheme.secondaryContainer,
        onInfo: scheme.onSecondaryContainer,
      ),
    );
  }
}
