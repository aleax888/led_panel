import 'package:flutter/material.dart';
import 'package:led_panel/data/models/led_panel/led_panel_config_model.dart';
import 'package:led_panel/data/models/led_panel/text_config_model.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/wave_config_model.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/leds_config_model.dart';
import 'package:led_panel/data/models/led_panel/background_configs/linear_gradient_config_model.dart';

final samplePanel = LedPanelConfigModel(
  id: 'station',
  createdAt: DateTime.utc(2024, 5, 12),
  text: const TextConfigModel(
    message: 'Station 12',
    fontSize: 172,
    color: Colors.amber,
  ),
  animation: const WaveConfigModel(amplitude: 23, frequency: 2),
  background: const LinearGradientConfigModel(
    colors: [Colors.blue, Colors.black],
    stops: [0.2, 0.8],
    tilt: 0.4,
  ),
  leds: const LedsConfigModel(size: 9, padding: 1),
);
