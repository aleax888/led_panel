import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:led_panel/data/models/led_panel/led_panel_config_model.dart';
import 'package:led_panel/data/models/led_panel/background_configs/background_config_model.dart';
import 'package:led_panel/data/models/led_panel/background_configs/image_config_model.dart';
import 'package:led_panel/data/models/led_panel/background_configs/solid_color_config_model.dart';
import 'package:led_panel/data/models/led_panel/background_configs/linear_gradient_config_model.dart';

void main() {
  for (final config in const <BackgroundConfigModel>[
    ImageConfigModel(url: '/photos/test.jpg'),
    SolidColorConfigModel(color: Colors.blue),
    LinearGradientConfigModel(
      colors: [Colors.red, Colors.green],
      stops: [0.1, 0.9],
      tilt: 1.2,
    ),
  ]) {
    test('${config.type.name} can be restored from a saved panel', () {
      final original = LedPanelConfigModel(background: config);
      final loaded = LedPanelConfigModel.fromJson(original.toJson()).background;
      expect(loaded.runtimeType, config.runtimeType);
      expect(loaded.toJson(), config.toJson());
    });
  }
}
