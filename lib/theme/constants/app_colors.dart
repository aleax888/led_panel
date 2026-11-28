import 'package:flutter/material.dart';
import '../palettes/app_status_colors.dart';

abstract interface class AppColors {
  AppColorVariant get light;
  AppColorVariant get dark;
}

extension AppColorsBrightness on AppColors {
  AppColorVariant forBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;
}

@immutable
class AppColorVariant {
  const AppColorVariant({
    required this.scheme,
    required this.scaffoldBackground,
    required this.inputFill,
    required this.disabledBackground,
    required this.disabledForeground,
    required this.textAction,
    required this.status,
  });

  final ColorScheme scheme;
  final Color scaffoldBackground;
  final Color inputFill;
  final Color disabledBackground;
  final Color disabledForeground;
  final Color textAction;
  final AppStatusColors status;
}
