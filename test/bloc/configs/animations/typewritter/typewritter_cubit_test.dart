import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/bloc/configs/animations/typewritter/typewritter_cubit.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/typewriter_config_model.dart';

void main() {
  test('onCharacterDurationNoiseChanged updates a restored configuration', () {
    const initial = TypewriterConfigModel(
      completionPause: Duration(seconds: 2),
    );
    final cubit = TypewritterCubit(config: initial);
    addTearDown(cubit.close);
    expect(cubit.state.config.toJson(), initial.toJson());
    cubit.onCharacterDurationNoiseChanged(120);
    expect(
      cubit.state.config.characterDurationNoise,
      const Duration(milliseconds: 120),
    );
    expect(cubit.state.config.completionPause, const Duration(seconds: 2));
  });
}
