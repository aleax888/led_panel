import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/bloc/configs/animations/marquee/marquee_cubit.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/marquee_config_model.dart';

void main() {
  test('onTravelTimeChanged updates a restored configuration', () {
    const initial = MarqueeConfigModel(direction: .toRight);
    final cubit = MarqueeCubit(config: initial);
    addTearDown(cubit.close);
    expect(cubit.state.config.toJson(), initial.toJson());
    cubit.onTravelTimeChanged(45);
    expect(cubit.state.config.travelTimeMs, 45);
    expect(cubit.state.config.direction.name, "toRight");
  });
}
