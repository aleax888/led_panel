import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/bloc/configs/animations/crawl/crawl_cubit.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/crawl_config_model.dart';

void main() {
  test('onTiltChanged updates a restored configuration', () {
    const initial = CrawlConfigModel(travelTimeMs: 42);
    final cubit = CrawlCubit(config: initial);
    addTearDown(cubit.close);
    expect(cubit.state.config.toJson(), initial.toJson());
    cubit.onTiltChanged(0);
    expect(cubit.state.config.tilt, 0);
    expect(cubit.state.config.perspective, initial.perspective);
    expect(cubit.state.config.travelTimeMs, 42);
  });
}
