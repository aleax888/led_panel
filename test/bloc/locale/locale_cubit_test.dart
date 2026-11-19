import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:led_panel/bloc/locale/locale_cubit.dart';
import 'package:led_panel/data/enums/locale_enum.dart';

void main() {
  test('loads the saved locale and persists changes', () async {
    SharedPreferences.setMockInitialValues({'locale': 'es'});
    final cubit = LocaleCubit();
    addTearDown(cubit.close);
    expect((await cubit.stream.first).locale.name, 'es');
    await cubit.changeLocaleMode(LocaleEnum.de);
    expect(cubit.state.locale.name, 'de');
    expect((await SharedPreferences.getInstance()).getString('locale'), 'de');
  });
}
