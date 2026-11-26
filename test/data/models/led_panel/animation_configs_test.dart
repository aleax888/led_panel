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
  test('stored durations retain their rates when reopened', () {
    expect(MarqueeConfigModel.fromJson({'travel_time_ms': 4000}).speed, 25);
    expect(CrawlConfigModel.fromJson({'travel_time_ms': 2000}).speed, 50);
    expect(WaveConfigModel.fromJson({'period_ms': 2000}).frequencyHz, 0.5);
    expect(WaveConfigModel.fromJson({'period_ms': 0}).frequencyHz, 0);
  });

  for (final config in const <AnimationConfigModel>[
    NoneConfigModel(),
    MarqueeConfigModel(speed: 17, direction: .toRight),
    CrawlConfigModel(speed: 32, tilt: -0.3),
    WaveConfigModel(amplitude: 0.25, frequencyHz: 0.8),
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
