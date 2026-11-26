import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/bloc/configs/leds/leds_cubit.dart';
import 'package:led_panel/data/models/led_panel/leds_config_model.dart';

void main() {
  test('onSizeChanged updates a restored configuration', () {
    const initial = LedsConfigModel(spacing: 0.3);
    final cubit = LedsCubit(config: initial);
    addTearDown(cubit.close);
    expect(cubit.state.config.toJson(), initial.toJson());
    cubit.onSizeChanged(0.12);
    expect(cubit.state.config.size, 0.12);
    expect(cubit.state.config.spacing, 0.3);
  });
}
