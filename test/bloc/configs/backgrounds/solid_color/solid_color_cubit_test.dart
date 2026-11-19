import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:led_panel/bloc/configs/backgrounds/solid_color/solid_color_cubit.dart';
import 'package:led_panel/data/models/led_panel/background_configs/solid_color_config_model.dart';

void main() {
  test('onColorChanged updates a restored configuration', () {
    const initial = SolidColorConfigModel(color: Colors.green);
    final cubit = SolidColorCubit(config: initial);
    addTearDown(cubit.close);
    expect(cubit.state.config.toJson(), initial.toJson());
    cubit.onColorChanged(Colors.blue);
    expect(cubit.state.config.color, Colors.blue);
  });
}
