import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:led_panel/data/repositories/theme/shared_preferences_theme_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));
  for (final value in ThemeMode.values) {
    test('reloads ${value.name} from preferences', () async {
      await SharedPrefsThemeRepository().saveThemeMode(value);
      expect(await SharedPrefsThemeRepository().getThemeMode(), value);
    });
  }
}
