import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:led_panel/bloc/theme/theme_cubit.dart';

void main() {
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
}
