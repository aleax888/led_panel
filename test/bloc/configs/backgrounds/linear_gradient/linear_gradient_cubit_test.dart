import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:led_panel/bloc/configs/backgrounds/linear_gradient/linear_gradient_cubit.dart';
import 'package:led_panel/data/models/led_panel/background_configs/linear_gradient_config_model.dart';

void main() {
  test('onGradientChanged updates a restored configuration', () {
    const initial = LinearGradientConfigModel(tilt: 0.75);
    final cubit = LinearGradientCubit(config: initial);
    addTearDown(cubit.close);
    expect(cubit.state.config.toJson(), initial.toJson());
    cubit.onGradientChanged([Colors.red, Colors.black], [0.1, 1]);
    expect(cubit.state.config.colors, [Colors.red, Colors.black]);
    expect(cubit.state.config.stops, [0.1, 1]);
    expect(cubit.state.config.tilt, 0.75);
  });
}
