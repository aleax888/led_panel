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
      NumericValueSelector<double>(
        label: context.locale.characterDuration,
        help: context.locale.letterTimeHelp,
        unit: 's',
        value: config.characterDuration.inMilliseconds / 1000,
        values: const [
          0.02,
          0.03,
          0.04,
          0.05,
          0.06,
          0.08,
          0.1,
          0.15,
          0.2,
          0.3,
          0.5,
        ],
        onChanged: (duration) => typewritterCubit.onCharacterDurationChanged(
          (duration * 1000).round(),
        ),
      ),

      // Noise ----------------------------------------------
      NumericValueSelector<double>(
        label: context.locale.characterDurationNoise,
        help: context.locale.delayHelp,
        unit: 's',
        value: config.characterDurationNoise.inMilliseconds / 1000,
        values: const [0, 0.02, 0.05, 0.1, 0.2, 0.3, 0.4, 0.6, 0.8, 1],
        onChanged: (duration) => typewritterCubit
            .onCharacterDurationNoiseChanged((duration * 1000).round()),
      ),

      // Completion Pause ----------------------------------------------
      NumericValueSelector<double>(
        label: context.locale.completionPause,
        help: context.locale.pauseHelp,
        unit: 's',
        value: config.completionPause.inMilliseconds / 1000,
        values: const [0, 0.1, 0.25, 0.5, 0.75, 1, 1.5, 2, 3, 4, 5],
        onChanged: (duration) => typewritterCubit.onCompletionPauseChanged(
          (duration * 1000).round(),
        ),
      ),
    ];
  }

  @override
  AnimationConfigModel currentConfig(BuildContext context) =>
      context.read<TypewritterCubit>().state.config;
}
