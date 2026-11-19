import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/bloc/configs/backgrounds/image/image_cubit.dart';
import 'package:led_panel/data/models/led_panel/background_configs/image_config_model.dart';

void main() {
  test('onUrlChanged updates a restored configuration', () {
    const initial = ImageConfigModel(url: '/old.jpg');
    final cubit = ImageCubit(config: initial);
    addTearDown(cubit.close);
    expect(cubit.state.config.toJson(), initial.toJson());
    cubit.onUrlChanged('/new.jpg');
    expect(cubit.state.config.url, '/new.jpg');
  });
}
