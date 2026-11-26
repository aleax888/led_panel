import 'package:flutter/material.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/configs/animations/scramble/scramble_cubit.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/animation_config_model.dart';
import 'package:led_panel/presentation/widgets/input_label.dart';
import 'package:led_panel/presentation/widgets/fields/animation_fields/animation_fields.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/numeric_value_selector.dart';

/// Class that builds the scramble fields for the scramble animation configuration.
class ScrambleFields extends AnimationFields {
  const ScrambleFields();

  @override
  List<Widget> build(
    BuildContext context,
    void Function(AnimationConfigModel) sync,
  ) {
    final scrambleCubit = context.watch<ScrambleCubit>();
    scrambleCubit.stream.listen((state) {
      sync(state.config);
    });
    final config = scrambleCubit.state.config;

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
            scrambleCubit.onCharacterDurationChanged(duration * 10),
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
            scrambleCubit.onCompletionPauseChanged(duration * 10),
      ),

      // Scramble Characters ----------------------------------------------
      InputLabel(
        label: context.locale.scrambleCharacters,
        help: context.locale.symbolsHelp,
        child: TextFormField(
          initialValue: config.scrambleCharacters,
          onChanged: (characters) =>
              scrambleCubit.onScrambleCharactersChanged(characters),
          onEditingComplete: () => FocusScope.of(context).unfocus(),
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
        ),
      ),
    ];
  }

  @override
  AnimationConfigModel currentConfig(BuildContext context) =>
      context.read<ScrambleCubit>().state.config;
}
