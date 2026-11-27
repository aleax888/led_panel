import 'package:led_panel/data/models/led_panel/led_panel_config_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:led_panel/bloc/led_panel_list/led_panel_list_bloc.dart';
import 'package:led_panel/data/repositories/led_panel_list/shared_preferences_led_panel_list_repository.dart';
import '../../support/panel_fixture.dart';

void main() {
  test(
    'opens newest first, saves an ID, toggles favorite and deletes',
    () async {
      SharedPreferences.setMockInitialValues({});
      final repo = SharedPrefsLedPanelListRepository();
      await repo.save(samplePanel);
      await repo.save(
        samplePanel.copyWith(id: 'later', createdAt: DateTime.utc(2025)),
      );
      final bloc = LedPanelListBloc();
      addTearDown(bloc.close);
      final opened = bloc.stream.take(2).toList();
      bloc.add(LedPanelListOpened());
      final states = await opened;
      expect(states.first.isLoading, isTrue);
      expect(states.last.isLoading, isFalse);
      expect(states.last.configList.map((p) => p.id), ['later', 'station']);
      final saved = bloc.stream.first;
      String? callbackId;
      bloc.add(
        LedPanelListConfigSaved(
          initialConfig: const LedPanelConfigModel(),
          config: LedPanelConfigModel(text: samplePanel.text),
          onSaved: (p) => callbackId = p.id,
        ),
      );
      final panel = (await saved).configList.first;
      expect(panel.id, isNotNull);
      expect(callbackId, panel.id);
      final favorite = bloc.stream.first;
      bloc.add(LedPanelListFavorite(panel));
      expect((await favorite).configList.first.favorite, isTrue);
      final deleted = bloc.stream.first;
      bloc.add(LedPanelListConfigDeleted(panel.id!));
      expect((await deleted).configList.map((p) => p.id), ['later', 'station']);
    },
  );

  test('skips unchanged new and existing panels', () async {
    SharedPreferences.setMockInitialValues({});
    final repo = SharedPrefsLedPanelListRepository();
    await repo.save(samplePanel);
    final bloc = LedPanelListBloc();
    final states = bloc.stream.toList();
    for (final panel in [const LedPanelConfigModel(), samplePanel]) {
      bloc.add(
        LedPanelListConfigSaved(
          initialConfig: panel,
          config: panel.copyWith(text: panel.text.copyWith()),
          onSaved: (_) => fail('Unexpected save'),
        ),
      );
    }
    await bloc.close();
    expect(await states, isEmpty);
    expect((await repo.getAll()).single.toJson(), samplePanel.toJson());
  });
}
