import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/data/models/led_panel/led_panel_config_model.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/animation_config_model.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/none_config_model.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/marquee_config_model.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/crawl_config_model.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/wave_config_model.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/scramble_config_model.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/typewriter_config_model.dart';

void main() {
  for (final config in const <AnimationConfigModel>[
    NoneConfigModel(),
    MarqueeConfigModel(travelTimeMs: 17, direction: .toRight),
    CrawlConfigModel(travelTimeMs: 32, tilt: -0.3),
    WaveConfigModel(amplitude: 0.25, periodMs: 1250),
    ScrambleConfigModel(scrambleCharacters: 'abc'),
    TypewriterConfigModel(characterDuration: Duration(milliseconds: 250)),
  ]) {
    test('${config.type.name} can be restored from a saved panel', () {
      final original = LedPanelConfigModel(animation: config);
      final loaded = LedPanelConfigModel.fromJson(original.toJson()).animation;
      expect(loaded.runtimeType, config.runtimeType);
      expect(loaded.toJson(), config.toJson());
    });
  }
}
