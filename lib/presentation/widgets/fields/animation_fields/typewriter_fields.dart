import 'package:flutter/material.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/configs/animations/typewritter/typewritter_cubit.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/animation_config_model.dart';
import 'package:led_panel/presentation/widgets/fields/animation_fields/animation_fields.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/numeric_value_selector.dart';

/// Class that builds the typewriter fields for the typewriter animation configuration.
class TypewriterFields extends AnimationFields {
  const TypewriterFields();

  @override
  List<Widget> build(
    BuildContext context,
    void Function(AnimationConfigModel) sync,
  ) {
    final typewritterCubit = context.watch<TypewritterCubit>();
    typewritterCubit.stream.listen((state) {
      sync(state.config);
    });
    final config = typewritterCubit.state.config;

    return [
      // Character Duration ----------------------------------------------
      NumericValueSelector(
        label: context.locale.characterDuration,
        help: context.locale.letterTimeHelp,
        decimalPlaces: 2,
        unit: 's',
        value: (config.characterDuration.inMilliseconds / 10).round(),
        minValue: 2,
        maxValue: 50,
        onChanged: (duration) =>
            typewritterCubit.onCharacterDurationChanged(duration * 10),
      ),

      // Noise ----------------------------------------------
      NumericValueSelector(
        label: context.locale.characterDurationNoise,
        help: context.locale.delayHelp,
        decimalPlaces: 2,
        unit: 's',
        value: (config.characterDurationNoise.inMilliseconds / 10).round(),
        minValue: 0,
        maxValue: 100,
        onChanged: (duration) =>
            typewritterCubit.onCharacterDurationNoiseChanged(duration * 10),
      ),

      // Completion Pause ----------------------------------------------
      NumericValueSelector(
        label: context.locale.completionPause,
        help: context.locale.pauseHelp,
        decimalPlaces: 2,
        unit: 's',
        value: (config.completionPause.inMilliseconds / 10).round(),
        minValue: 0,
        maxValue: 500,
        onChanged: (duration) =>
            typewritterCubit.onCompletionPauseChanged(duration * 10),
      ),
    ];
  }

  @override
  AnimationConfigModel currentConfig(BuildContext context) =>
      context.read<TypewritterCubit>().state.config;
}
