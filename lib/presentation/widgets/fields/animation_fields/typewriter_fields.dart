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
        seconds: true,
        unit: 's',
        value: config.characterDuration.inMilliseconds,
        minValue: 20,
        maxValue: 500,
        onChanged: (duration) =>
            typewritterCubit.onCharacterDurationChanged(duration),
      ),

      // Noise ----------------------------------------------
      NumericValueSelector(
        label: context.locale.characterDurationNoise,
        seconds: true,
        unit: 's',
        value: config.characterDurationNoise.inMilliseconds,
        minValue: 0,
        maxValue: 1000,
        onChanged: (duration) =>
            typewritterCubit.onCharacterDurationNoiseChanged(duration),
      ),

      // Completion Pause ----------------------------------------------
      NumericValueSelector(
        label: context.locale.completionPause,
        seconds: true,
        unit: 's',
        value: config.completionPause.inMilliseconds,
        minValue: 0,
        maxValue: 5000,
        onChanged: (duration) =>
            typewritterCubit.onCompletionPauseChanged(duration),
      ),
    ];
  }

  @override
  AnimationConfigModel currentConfig(BuildContext context) =>
      context.read<TypewritterCubit>().state.config;
}
