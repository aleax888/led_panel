import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/configs/backgrounds/radial_gradient/radial_gradient_cubit.dart';
import 'package:led_panel/data/models/led_panel/background_configs/background_config_model.dart';
import 'package:led_panel/data/models/led_panel/background_configs/radial_gradient_config_model.dart';
import 'package:led_panel/presentation/widgets/fields/background_fields/background_fields.dart';
import 'package:led_panel/presentation/widgets/gradient_editor/radial_gradient_editor.dart';

class RadialGradientFields implements BackgroundFields {
  const RadialGradientFields();

  @override
  List<Widget> build(
    BuildContext context,
    ValueChanged<BackgroundConfigModel> sync,
  ) {
    final radialGradientCubit = context.watch<RadialGradientCubit>();
    radialGradientCubit.stream.listen((state) {
      sync(state.config);
    });
    final config = radialGradientCubit.state.config;

    return [
      RadialGradientEditor(
        config: config,
        onCenterChanged: radialGradientCubit.onCenterChanged,
        onRadiusChanged: radialGradientCubit.onRadiusChanged,
        onStopsChanged: (stops) {
          radialGradientCubit.onGradientChanged(
            [for (final stop in stops) stop.color],
            [for (final stop in stops) stop.position / 100],
          );
        },
      ),
    ];
  }

  @override
  RadialGradientConfigModel currentConfig(BuildContext context) =>
      context.read<RadialGradientCubit>().state.config;
}
