import 'package:flutter/material.dart';
import '../palettes/app_colors.dart';
import '../constants/app_radius.dart';
import '../constants/app_sizes.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';

/// Estilos de los distintos tipos de botones de la app.
class AppButtonStyles {
  AppButtonStyles._();

  static const TextStyle _labelStyle = TextStyle(
    fontFamily: AppTypography.fontRoboto,
    fontSize: AppTypography.sizeButton,
    fontWeight: AppTypography.semiBold,
    letterSpacing: AppTypography.letterSpacingButton,
  );

  /// Botón principal (acción primaria de la pantalla).
  static ElevatedButtonThemeData elevatedButtonTheme(AppColorVariant colors) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colors.scheme.primaryContainer,
        foregroundColor: colors.scheme.onPrimaryContainer,
        disabledBackgroundColor: colors.disabledBackground,
        disabledForegroundColor: colors.disabledForeground,
        minimumSize: const Size(
          AppSizes.buttonMinWidth,
          AppSizes.buttonHeightMd,
        ),
        padding: AppSpacing.buttonPadding,
        elevation: AppSizes.elevationSm,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.borderRadiusLg,
        ),
        textStyle: _labelStyle,
      ),
    );
  }

  /// Botón secundario (acción alternativa, menos peso visual).
  static OutlinedButtonThemeData outlinedButtonTheme(AppColorVariant colors) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.scheme.secondary,
        disabledForegroundColor: colors.disabledForeground,
        minimumSize: const Size(
          AppSizes.buttonMinWidth,
          AppSizes.buttonHeightMd,
        ),
        padding: AppSpacing.buttonPadding,
        side: BorderSide(
          color: colors.scheme.outline,
          width: AppSizes.borderWidthMedium,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.borderRadiusMd,
        ),
        textStyle: _labelStyle,
      ),
    );
  }

  /// Botón terciario (acciones de bajo énfasis, tipo "Cancelar").
  static TextButtonThemeData textButtonTheme(AppColorVariant colors) {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colors.textAction,
        disabledForegroundColor: colors.disabledForeground,
        minimumSize: const Size(
          AppSizes.buttonMinWidth,
          AppSizes.buttonHeightSm,
        ),
        padding: AppSpacing.buttonPadding,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.borderRadiusSm,
        ),
        textStyle: _labelStyle,
      ),
    );
  }

  /// Botón flotante de acción (FAB).
  static FloatingActionButtonThemeData floatingActionButtonTheme(
    AppColorVariant colors,
  ) {
    return FloatingActionButtonThemeData(
      backgroundColor: colors.scheme.primaryContainer,
      foregroundColor: colors.scheme.onPrimaryContainer,
      elevation: AppSizes.elevationMd,
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.borderRadiusLg,
      ),
    );
  }
}
