import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_radius.dart';
import '../constants/app_sizes.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';

/// Theme de los campos de texto (TextField / TextFormField).
class AppInputTheme {
  AppInputTheme._();

  static InputDecorationThemeData build(AppColorVariant colors) {
    final OutlineInputBorder baseBorder = OutlineInputBorder(
      borderRadius: AppRadius.borderRadiusLg,
      borderSide: BorderSide(
        color: colors.scheme.outline,
        width: AppSizes.borderWidthThin,
      ),
    );

    return InputDecorationThemeData(
      filled: true,
      fillColor: colors.inputFill,
      contentPadding: AppSpacing.inputPadding,
      border: baseBorder,
      enabledBorder: baseBorder,
      focusedBorder: baseBorder.copyWith(
        borderSide: BorderSide(
          color: colors.scheme.primary,
          width: AppSizes.borderWidthThick,
        ),
      ),
      errorBorder: baseBorder.copyWith(
        borderSide: BorderSide(
          color: colors.scheme.error,
          width: AppSizes.borderWidthThin,
        ),
      ),
      focusedErrorBorder: baseBorder.copyWith(
        borderSide: BorderSide(
          color: colors.scheme.error,
          width: AppSizes.borderWidthThick,
        ),
      ),
      disabledBorder: baseBorder.copyWith(
        borderSide: BorderSide(
          color: colors.disabledBackground,
          width: AppSizes.borderWidthThin,
        ),
      ),
      hintStyle: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeBodyMd,
        color: colors.scheme.onSurfaceVariant,
      ),
      labelStyle: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeBodyMd,
        color: colors.scheme.onSurface,
      ),
      errorStyle: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeCaption,
        color: colors.scheme.error,
      ),
    );
  }
}
