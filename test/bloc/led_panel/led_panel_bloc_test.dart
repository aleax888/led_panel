import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/bloc/led_panel/led_panel_bloc.dart';
import 'package:led_panel/data/models/led_panel/led_panel_config_model.dart';
import '../../support/panel_fixture.dart';

void main() {
  test('select, edit individual sections and reset the active panel', () async {
    final bloc = LedPanelBloc();
    addTearDown(bloc.close);
    Future<LedPanelConfigModel> apply(LedPanelEvent event) async {
      final next = bloc.stream.first;
      bloc.add(event);
      return (await next).config;
    }

    const defaults = LedPanelConfigModel();
    expect(
      (await apply(LedPanelConfigSelected(samplePanel))).toJson(),
      samplePanel.toJson(),
    );
    var expected = samplePanel;
    Future<void> checkEdit(
      LedPanelEvent event,
      LedPanelConfigModel updated,
    ) async {
      expect((await apply(event)).toJson(), updated.toJson());
      expect(bloc.state.initialConfig, same(samplePanel));
      expected = updated;
    }

    await checkEdit(
      LedPanelTextConfigChanged(defaults.text),
      expected.copyWith(text: defaults.text),
    );
    await checkEdit(
      LedPanelAnimationTypeChanged(defaults.animation),
      expected.copyWith(animation: defaults.animation),
    );
    await checkEdit(
      LedPanelAnimationConfigChanged(samplePanel.animation),
      expected.copyWith(animation: samplePanel.animation),
    );
    await checkEdit(
      LedPanelBackgroundTypeChanged(defaults.background),
      expected.copyWith(background: defaults.background),
    );
    await checkEdit(
      LedPanelBackgroundConfigChanged(samplePanel.background),
      expected.copyWith(background: samplePanel.background),
    );
    await checkEdit(
      LedPanelLedsConfigChanged(defaults.leds),
      expected.copyWith(leds: defaults.leds),
    );
    expect((await apply(LedPanelUnselected())).toJson(), defaults.toJson());
    expect(bloc.state.initialConfig.isEqual(defaults), isTrue);
  });
}
