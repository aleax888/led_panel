import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:led_panel/data/enums/locale_enum.dart';
import 'package:led_panel/data/repositories/locale/shared_preferences_locale_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));
  for (final value in LocaleEnum.values) {
    test('reloads ${value.name} from preferences', () async {
      await SharedPrefsLocaleRepository().saveLocale(value);
      expect(await SharedPrefsLocaleRepository().getLocale(), value);
    });
  }
}
