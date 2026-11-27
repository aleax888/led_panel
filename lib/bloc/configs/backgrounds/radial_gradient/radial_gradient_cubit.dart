import 'package:bloc/bloc.dart';
import 'package:led_panel/data/models/led_panel/background_configs/radial_gradient_config_model.dart';

class RadialGradientCubit extends Cubit<RadialGradientConfigModel> {
  RadialGradientCubit({RadialGradientConfigModel? config})
    : super(config ?? const RadialGradientConfigModel());

  void update(RadialGradientConfigModel config) => emit(config);
}
