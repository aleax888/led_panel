import 'package:flutter/material.dart';
import 'package:led_panel/data/repositories/theme/theme_repository.dart';
import 'package:led_panel/data/repositories/theme/shared_preferences_theme_repository.dart';

import 'package:bloc/bloc.dart';
import 'package:led_panel/theme/palettes/app_palette_enum.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit({ThemeRepository? repository})
    : _repository = repository ?? SharedPrefsThemeRepository(),
      super(const ThemeState()) {
    _ready = _load();
  }

  final ThemeRepository _repository;
  late final Future<void> _ready;

  Future<void> _load() async {
    final mode = await _repository.getThemeMode();
    final palette = await _repository.getPalette();
    if (!isClosed) {
      emit(ThemeState(themeMode: mode ?? ThemeMode.system, palette: palette));
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _ready;
    if (isClosed) return;
    emit(state.copyWith(themeMode: mode));
    await _repository.saveThemeMode(mode);
  }

  Future<void> switchThemeMode() async {
    await _ready;
    await setThemeMode(
      state.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark,
    );
  }

  Future<void> selectPalette(AppPaletteEnum palette) async {
    await _ready;
    if (isClosed) return;
    emit(state.copyWith(palette: palette));
    await _repository.savePalette(palette);
  }
}
