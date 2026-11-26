import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:led_panel/data/repositories/led_panel_list/shared_preferences_led_panel_list_repository.dart';
import '../../support/panel_fixture.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  test(
    'discards the old alpha list and retains new panels and preferences',
    () async {
      SharedPreferences.setMockInitialValues({
        'led_panel_list': 'old data',
        'locale': 'es',
      });
      final repo = SharedPrefsLedPanelListRepository();
      expect(await repo.getAll(), isEmpty);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.containsKey('led_panel_list'), isFalse);
      expect(prefs.getString('locale'), 'es');
      await repo.save(samplePanel);
      expect((await repo.getAll()).single.id, samplePanel.id);
    },
  );
  test(
    'editing replaces one ID and deletion preserves the other panel',
    () async {
      final repo = SharedPrefsLedPanelListRepository();
      expect(await repo.getAll(), isEmpty);
      await repo.save(samplePanel);
      final second = samplePanel.copyWith(id: 'platform');
      await repo.save(second);
      final edited = samplePanel.copyWith(
        text: samplePanel.text.copyWith(message: 'Changed'),
      );
      await repo.save(edited);
      final reopened = SharedPrefsLedPanelListRepository();
      final panels = await reopened.getAll();
      expect(
        panels.map((p) => p.toJson()),
        unorderedEquals([edited.toJson(), second.toJson()]),
      );
      await reopened.delete('station');
      expect((await repo.getAll()).single.toJson(), second.toJson());
      await repo.clear();
      expect(await reopened.getAll(), isEmpty);
    },
  );
}
