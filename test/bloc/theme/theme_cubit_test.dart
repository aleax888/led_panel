import 'package:flutter/material.dart';
import 'package:led_panel/theme/palettes/app_palette_enum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:led_panel/bloc/theme/theme_cubit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads the saved theme and persists changes', () async {
    SharedPreferences.setMockInitialValues({'theme_mode': 'light'});
    final cubit = ThemeCubit();
    addTearDown(cubit.close);
    expect((await cubit.stream.first).themeMode.name, 'light');
    await cubit.switchThemeMode();
    expect(cubit.state.themeMode.name, 'dark');
    expect(
      (await SharedPreferences.getInstance()).getString('theme_mode'),
      'dark',
    );
  });

  test(
    'an early palette change preserves the saved mode and survives restart',
    () async {
      SharedPreferences.setMockInitialValues({'theme_mode': 'dark'});
      final cubit = ThemeCubit();
      addTearDown(cubit.close);
      await cubit.selectPalette(AppPaletteEnum.ocean);
      expect(cubit.state.themeMode, ThemeMode.dark);
      await cubit.setThemeMode(ThemeMode.system);
      expect(cubit.state.palette, AppPaletteEnum.ocean);

      final restored = ThemeCubit();
      addTearDown(restored.close);
      final state = await restored.stream.first;
      expect(state.themeMode, ThemeMode.system);
      expect(state.palette, AppPaletteEnum.ocean);
    },
  );
}
