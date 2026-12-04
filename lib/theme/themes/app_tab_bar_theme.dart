import 'package:flutter/material.dart';
import '../constants/app_radius.dart';
import '../constants/app_typography.dart';

/// Theme de la barra de pestañas.
class AppTabBarTheme {
  AppTabBarTheme._();

  static TabBarThemeData build(ColorScheme scheme) {
    return TabBarThemeData(
      indicator: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: AppRadius.borderRadiusLg,
      ),
      dividerColor: Colors.transparent,
      labelColor: scheme.onTertiaryContainer,
      unselectedLabelColor: scheme.secondary,
      labelStyle: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeBodyMd,
        fontWeight: AppTypography.bold,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: AppTypography.fontRoboto,
        fontSize: AppTypography.sizeBodyMd,
        fontWeight: AppTypography.medium,
      ),
      indicatorSize: .tab,
    );
  }
}
