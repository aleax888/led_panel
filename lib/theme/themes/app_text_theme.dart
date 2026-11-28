import 'package:flutter/material.dart';
import '../constants/app_typography.dart';

/// Construye el [TextTheme] de la app a partir de los valores
/// definidos en [AppTypography] y [ColorScheme].
class AppTextTheme {
  AppTextTheme._();

  static TextTheme build(ColorScheme scheme) {
    return TextTheme(
      displayLarge: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeDisplay,
        fontWeight: AppTypography.bold,
        height: AppTypography.lineHeightTight,
        letterSpacing: AppTypography.letterSpacingTight,
        color: scheme.onSurface,
      ),
      headlineLarge: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeHeadlineLg,
        fontWeight: AppTypography.bold,
        height: AppTypography.lineHeightTight,
        color: scheme.onSurface,
      ),
      headlineMedium: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeHeadlineMd,
        fontWeight: AppTypography.semiBold,
        height: AppTypography.lineHeightNormal,
        color: scheme.onSurface,
      ),
      headlineSmall: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeHeadlineSm,
        fontWeight: AppTypography.semiBold,
        height: AppTypography.lineHeightNormal,
        color: scheme.onSurface,
      ),
      titleLarge: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeTitleLg,
        fontWeight: AppTypography.semiBold,
        height: AppTypography.lineHeightNormal,
        color: scheme.onSurface,
      ),
      titleMedium: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeTitleMd,
        fontWeight: AppTypography.medium,
        height: AppTypography.lineHeightNormal,
        color: scheme.onSurface,
      ),
      titleSmall: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeBodyMd,
        fontWeight: AppTypography.medium,
        height: AppTypography.lineHeightNormal,
        color: scheme.onSurfaceVariant,
      ),
      bodyLarge: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeBodyLg,
        fontWeight: AppTypography.regular,
        height: AppTypography.lineHeightRelaxed,
        color: scheme.onSurface,
      ),
      bodyMedium: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeBodyMd,
        fontWeight: AppTypography.regular,
        height: AppTypography.lineHeightRelaxed,
        color: scheme.onSurfaceVariant,
      ),
      bodySmall: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeBodySm,
        fontWeight: AppTypography.regular,
        height: AppTypography.lineHeightNormal,
        color: scheme.onSurfaceVariant,
      ),
      labelLarge: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeButton,
        fontWeight: AppTypography.semiBold,
        letterSpacing: AppTypography.letterSpacingButton,
        color: scheme.onSurface,
      ),
      labelMedium: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeLabel,
        fontWeight: AppTypography.medium,
        letterSpacing: AppTypography.letterSpacingNormal,
        color: scheme.onSurfaceVariant,
      ),
      labelSmall: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeCaption,
        fontWeight: AppTypography.regular,
        color: scheme.onSurfaceVariant,
      ),
    );
  }
}
