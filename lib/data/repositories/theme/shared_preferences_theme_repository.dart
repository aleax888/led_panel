import 'package:led_panel/theme/palettes/app_palette_enum.dart';
import 'package:flutter/material.dart';
import 'package:led_panel/data/repositories/theme/theme_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Implementation of [ThemeRepository] that uses SharedPreferences for data persistence.
class SharedPrefsThemeRepository implements ThemeRepository {
  static const String _modeKey = 'theme_mode';
  static const String _paletteKey = 'theme_palette';

  @override
  Future<ThemeMode?> getThemeMode() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? value = prefs.getString(_modeKey);

    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => null,
    };
  }

  @override
  Future<void> saveThemeMode(ThemeMode themeMode) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_modeKey, themeMode.name);
  }

  @override
  Future<AppPaletteEnum> getPalette() async {
    final prefs = await SharedPreferences.getInstance();
    return AppPaletteEnum.fromId(prefs.getString(_paletteKey));
  }

  @override
  Future<void> savePalette(AppPaletteEnum palette) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_paletteKey, palette.id);
  }
}
