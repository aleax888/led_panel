import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/bloc/configs/text/text_cubit.dart';
import 'package:led_panel/data/models/led_panel/text_config_model.dart';

void main() {
  test('onMessageChanged updates a restored configuration', () {
    const initial = TextConfigModel(message: 'Saved', fontFamily: 'Inter');
    final cubit = TextCubit(config: initial);
    addTearDown(cubit.close);
    expect(cubit.state.config.toJson(), initial.toJson());
    cubit.onMessageChanged('Next\nstation');
    expect(cubit.state.config.message, 'Next station');
    expect(cubit.state.config.fontFamily, 'Inter');
  });
}
