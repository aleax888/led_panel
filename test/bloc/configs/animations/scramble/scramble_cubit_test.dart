import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/bloc/configs/animations/scramble/scramble_cubit.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/scramble_config_model.dart';

void main() {
  test('onCharacterDurationChanged updates a restored configuration', () {
    const initial = ScrambleConfigModel(scrambleCharacters: 'ABC');
    final cubit = ScrambleCubit(config: initial);
    addTearDown(cubit.close);
    expect(cubit.state.config.toJson(), initial.toJson());
    cubit.onCharacterDurationChanged(325);
    expect(
      cubit.state.config.characterDuration,
      const Duration(milliseconds: 325),
    );
    expect(cubit.state.config.scrambleCharacters, 'ABC');
  });
}
