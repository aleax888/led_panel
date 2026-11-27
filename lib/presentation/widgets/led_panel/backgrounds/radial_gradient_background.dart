import 'package:flutter/material.dart';
import 'package:led_panel/data/models/led_panel/background_configs/radial_gradient_config_model.dart';

class RadialGradientBackground extends StatelessWidget {
  final RadialGradientConfigModel config;

  const RadialGradientBackground({super.key, required this.config});

  @override
  Widget build(BuildContext context) =>
      DecoratedBox(decoration: BoxDecoration(gradient: config.gradient));
}
