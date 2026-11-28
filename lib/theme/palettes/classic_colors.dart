import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'app_status_colors.dart';

class ClassicColors implements AppColors {
  const ClassicColors();

  static const _status = AppStatusColors(
    success: Color(0xFF2E8A32),
    onSuccess: Colors.white,
    warning: Color(0xFFE0A83E),
    onWarning: Colors.black,
    info: Color(0xFF3E8FD6),
    onInfo: Colors.white,
  );

  @override
  AppColorVariant get light => const AppColorVariant(
    scheme: ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF45B649),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFF6BC96E),
      onPrimaryContainer: Color(0xFF1B1F16),
      secondary: Color(0xFFDCE35B),
      onSecondary: Color(0xFF1B1F16),
      secondaryContainer: Color(0xFFE8ED8C),
      onSecondaryContainer: Color(0xFF1B1F16),
      error: Color(0xFFD64545),
      onError: Color(0xFFFFFFFF),
      surface: Color(0xFFFFFFFF),
      onSurface: Color(0xFF1B1F16),
      outline: Color(0xFFD8DED0),
      shadow: Color(0x33000000),

      onSurfaceVariant: Color(0xFF5C6355),
      surfaceContainerHighest: Color(0xFFF0F2E9),
      outlineVariant: Color(0xFFE3E7DC),
      inverseSurface: Color(0xFF1B1F16),
      onInverseSurface: Colors.white,
    ),
    scaffoldBackground: Color(0xFFFAFAF5),
    inputFill: Color(0xFFFFFFFF),
    disabledBackground: Color(0xFFC7CBC1),
    disabledForeground: Color(0xFFA3A99B),
    textAction: Color(0xFF2E8A32),
    status: _status,
  );

  @override
  AppColorVariant get dark => const AppColorVariant(
    scheme: ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF6BC96E),
      onPrimary: Color(0xFF000000),
      primaryContainer: Color(0xFF2E8A32),
      onPrimaryContainer: Color(0xFFF2F5EC),
      secondary: Color(0xFFDCE35B),
      onSecondary: Color(0xFF1B1F16),
      secondaryContainer: Color(0xFFC0C93E),
      onSecondaryContainer: Color(0xFFF2F5EC),
      error: Color(0xFFD64545),
      onError: Color(0xFFFFFFFF),
      surface: Color(0xFF1E251E),
      onSurface: Color(0xFFF2F5EC),
      outline: Color(0xFF394536),
      shadow: Color(0x33000000),

      onSurfaceVariant: Color(0xFFB8C2AE),
      surfaceContainerHighest: Color(0xFF283029),
      outlineVariant: Color(0xFF323B2F),
      inverseSurface: Color(0xFF283029),
      onInverseSurface: Colors.white,
    ),
    scaffoldBackground: Color(0xFF121812),
    inputFill: Color(0xFF283029),
    disabledBackground: Color(0xFF394536),
    disabledForeground: Color(0xFF5C6355),
    textAction: Color(0xFF6BC96E),
    status: _status,
  );
}
