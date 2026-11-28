import 'package:led_panel/theme/palettes/app_palette_enum.dart';
import 'package:flutter/material.dart';

/// Abstract class representing a repository for managing theme settings.
abstract class ThemeRepository {
  Future<ThemeMode?> getThemeMode();
  Future<void> saveThemeMode(ThemeMode themeMode);
  Future<AppPaletteEnum> getPalette();
  Future<void> savePalette(AppPaletteEnum palette);
}
