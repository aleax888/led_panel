import 'package:flutter/material.dart';
import 'package:led_panel/presentation/widgets/option_selector/option_selector_factory.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/configs/animations/marquee/marquee_cubit.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/animation_config_model.dart';
import 'package:led_panel/presentation/widgets/fields/animation_fields/animation_fields.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/numeric_value_selector.dart';

/// Class that builds the marquee fields for the marquee animation configuration.
class MarqueeFields extends AnimationFields {
  const MarqueeFields();

  @override
  List<Widget> build(
    BuildContext context,
    void Function(AnimationConfigModel) sync,
  ) {
    final marqueeCubit = context.watch<MarqueeCubit>();
    marqueeCubit.stream.listen((state) {
      sync(state.config);
    });
    final config = marqueeCubit.state.config;

    return [
      // Direction ----------------------------------------------
      OptionSelectorFactory.marqueeDirection(
        context,
        selectedValue: config.direction,
        onChanged: (direction) => marqueeCubit.onDirectionChanged(direction),
      ),

      // Speed ----------------------------------------------
      NumericValueSelector<double>(
        label: context.locale.speed,
        help: context.locale.widthSpeedHelp,
        unit: '%/s',
        value: config.speed,
        values: const [
          0.0,
          25.0,
          50.0,
          75.0,
          100.0,
          125.0,
          150.0,
          175.0,
          200.0,
          225.0,
          250.0,
        ],
        onChanged: (speed) => marqueeCubit.onSpeedChanged(speed),
      ),
    ];
  }

  @override
  AnimationConfigModel currentConfig(BuildContext context) =>
      context.read<MarqueeCubit>().state.config;
}
