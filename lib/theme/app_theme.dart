import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_opacity.dart';
import 'styles/app_button_styles.dart';
import 'palettes/classic_colors.dart';
import 'palettes/app_colors.dart';
import 'themes/app_input_theme.dart';
import 'constants/app_radius.dart';
import 'constants/app_sizes.dart';
import 'constants/app_spacing.dart';
import 'themes/app_text_theme.dart';
import 'themes/app_tab_bar_theme.dart';
import 'constants/app_typography.dart';

/// Punto único de acceso al theme de la aplicación.
class AppTheme {
  AppTheme._();

  static ThemeData get light => build(const ClassicColors(), Brightness.light);
  static ThemeData get dark => build(const ClassicColors(), Brightness.dark);

  static ThemeData build(AppColors palette, Brightness brightness) {
    final colors = palette.forBrightness(brightness);
    final colorScheme = colors.scheme;
    final textTheme = AppTextTheme.build(colorScheme);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: AppTypography.fontRoboto,
      colorScheme: colorScheme,
      extensions: [colors.status],
      scaffoldBackgroundColor: colors.scaffoldBackground,
      canvasColor: colors.scaffoldBackground,
      dividerColor: colorScheme.outlineVariant,
      disabledColor: colors.disabledForeground,
      textTheme: textTheme,
      drawerTheme: DrawerThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: colorScheme.secondary,
        selectedTileColor: colorScheme.tertiaryContainer,
        selectedColor: colorScheme.onTertiaryContainer,
      ),

      // ---------------------------------------------------------------
      // AppBar
      // ---------------------------------------------------------------
      appBarTheme: AppBarThemeData(
        backgroundColor: colorScheme.secondaryContainer,
        foregroundColor: colorScheme.onSecondaryContainer,
        elevation: AppSizes.elevationNone,
        centerTitle: true,
        toolbarHeight: AppSizes.appBarHeight,
        titleTextStyle: textTheme.labelLarge?.copyWith(
          color: colorScheme.onSecondaryContainer,
        ),
        iconTheme: IconThemeData(
          color: colorScheme.onSecondaryContainer,
          size: AppSizes.iconMd,
        ),
      ),

      // ---------------------------------------------------------------
      // Botones
      // ---------------------------------------------------------------
      elevatedButtonTheme: AppButtonStyles.elevatedButtonTheme(colors),
      outlinedButtonTheme: AppButtonStyles.outlinedButtonTheme(colors),
      textButtonTheme: AppButtonStyles.textButtonTheme(colors),
      floatingActionButtonTheme: AppButtonStyles.floatingActionButtonTheme(
        colors,
      ),

      // ---------------------------------------------------------------
      // Inputs
      // ---------------------------------------------------------------
      inputDecorationTheme: AppInputTheme.build(colors),
      tabBarTheme: AppTabBarTheme.build(colorScheme),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colorScheme.outline,
        selectionColor: colorScheme.tertiary.withValues(alpha: 0.25),
        selectionHandleColor: colorScheme.tertiary,
      ),
      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty<Color?>.fromMap({
          WidgetState.disabled: null,
          WidgetState.selected: colorScheme.tertiary,
          WidgetState.any: colorScheme.surfaceContainerHighest,
        }),
        thumbColor: WidgetStateProperty<Color?>.fromMap({
          WidgetState.disabled: null,
          WidgetState.selected: colorScheme.onTertiary,
          WidgetState.any: colorScheme.outline,
        }),
      ),

      // ---------------------------------------------------------------
      // Cards
      // ---------------------------------------------------------------
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLow,
        elevation: AppSizes.elevationSm,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.borderRadiusMd,
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),

      // ---------------------------------------------------------------
      // Divisores
      // ---------------------------------------------------------------
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: AppSizes.dividerThickness,
        space: AppSpacing.md,
      ),

      // ---------------------------------------------------------------
      // Íconos
      // ---------------------------------------------------------------
      iconTheme: IconThemeData(
        color: colorScheme.onSurface,
        size: AppSizes.iconMd,
      ),

      // ---------------------------------------------------------------
      // Chips
      // ---------------------------------------------------------------
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surfaceContainerHigh,
        selectedColor: colorScheme.tertiaryContainer,
        checkmarkColor: colorScheme.onTertiaryContainer,
        labelStyle: WidgetStateTextStyle.resolveWith(
          (states) => textTheme.labelMedium!.copyWith(
            color: states.contains(WidgetState.selected)
                ? colorScheme.onTertiaryContainer
                : colorScheme.onSurfaceVariant,
          ),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xxs,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.borderRadiusFull,
        ),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),

      // ---------------------------------------------------------------
      // SnackBar
      // ---------------------------------------------------------------
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colorScheme.inverseSurface,
        contentTextStyle: TextStyle(
          fontFamily: AppTypography.fontRoboto,
          fontSize: AppTypography.sizeBodyMd,
          color: colorScheme.onInverseSurface,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.borderRadiusSm,
        ),
        behavior: SnackBarBehavior.floating,
      ),

      // ---------------------------------------------------------------
      // Slider
      // ---------------------------------------------------------------
      sliderTheme: SliderThemeData(
        activeTrackColor: colorScheme.tertiary,
        inactiveTrackColor: colorScheme.outlineVariant,
        thumbColor: colorScheme.tertiary,
        overlayColor: colorScheme.tertiary.withAlpha(AppOpacity.subtle),
        valueIndicatorColor: colorScheme.tertiary,
        valueIndicatorTextStyle: textTheme.labelMedium?.copyWith(
          color: colorScheme.onTertiary,
        ),
        trackHeight: AppSizes.sliderTrackHeight,
        thumbShape: const RoundSliderThumbShape(
          enabledThumbRadius: AppSizes.sliderThumbRadius,
        ),
        overlayShape: const RoundSliderOverlayShape(
          overlayRadius: AppSizes.sliderOverlayRadius,
        ),
      ),

      // ---------------------------------------------------------------
      // Diálogos
      // ---------------------------------------------------------------
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.borderRadiusLg,
        ),
        titleTextStyle: textTheme.headlineSmall,
        contentTextStyle: textTheme.bodyMedium,
      ),
    );
  }
}
