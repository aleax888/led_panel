import 'package:flutter/material.dart';
import 'package:led_panel/data/models/led_panel/background_configs/radial_gradient_config_model.dart';

import 'package:bloc/bloc.dart';

part 'radial_gradient_state.dart';

class RadialGradientCubit extends Cubit<RadialGradientState> {
  RadialGradientCubit({final RadialGradientConfigModel? config})
    : super(RadialGradientState(config: config));

  void onGradientChanged(List<Color> colors, List<double> stops) {
    emit(
      state.copyWith(
        config: state.config.copyWith(colors: colors, stops: stops),
      ),
    );
  }

  void onCenterChanged(Alignment center) {
    emit(state.copyWith(config: state.config.copyWith(center: center)));
  }

  void onRadiusChanged(double radius) {
    emit(state.copyWith(config: state.config.copyWith(radius: radius)));
  }
}
