import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/bloc/configs/animations/wave/wave_cubit.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/wave_config_model.dart';

void main() {
  test('onPhaseStepChanged updates a restored configuration', () {
    const initial = WaveConfigModel(amplitude: 0.3);
    final cubit = WaveCubit(config: initial);
    addTearDown(cubit.close);
    expect(cubit.state.config.toJson(), initial.toJson());
    cubit.onPhaseStepChanged(90);
    expect(cubit.state.config.phaseStep, closeTo(1.5708, 0.0001));
    expect(cubit.state.config.amplitude, 0.3);
  });
}
