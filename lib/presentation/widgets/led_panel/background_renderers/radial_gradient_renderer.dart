import 'package:flutter/material.dart';
import 'package:led_panel/data/models/led_panel/background_configs/radial_gradient_config_model.dart';
import 'package:led_panel/presentation/widgets/led_panel/background_renderers/background_renderer.dart';
import 'package:led_panel/presentation/widgets/led_panel/backgrounds/radial_gradient_background.dart';

class RadialGradientRenderer
    extends BackgroundRenderer<RadialGradientConfigModel> {
  const RadialGradientRenderer();

  @override
  Widget build(RadialGradientConfigModel config) =>
      RadialGradientBackground(config: config);
}
