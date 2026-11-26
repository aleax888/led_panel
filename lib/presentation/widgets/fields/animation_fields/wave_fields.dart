import 'package:flutter/material.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/configs/animations/wave/wave_cubit.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/animation_config_model.dart';
import 'package:led_panel/presentation/widgets/fields/animation_fields/animation_fields.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/numeric_value_selector.dart';

/// Class that builds the wave fields for the wave animation configuration.
class WaveFields extends AnimationFields {
  const WaveFields();

  @override
  List<Widget> build(
    BuildContext context,
    void Function(AnimationConfigModel) sync,
  ) {
    final waveCubit = context.watch<WaveCubit>();
    waveCubit.stream.listen((state) {
      sync(state.config);
    });
    final config = waveCubit.state.config;

    return [
      // Amplitude ----------------------------------------------
      NumericValueSelector(
        label: context.locale.amplitude,
        help: context.locale.amplitudeHelp,
        unit: '%',
        value: config.amplitudePercent,
        minValue: 0,
        maxValue: 100,
        onChanged: (amplitude) => waveCubit.onAmplitudeChanged(amplitude / 100),
      ),

      // Frequency ----------------------------------------------
      NumericValueSelector(
        label: context.locale.waveFrequency,
        help: context.locale.frequencyHelp,
        decimalPlaces: 3,
        unit: 'Hz',
        value: (config.frequencyHz * 1000).round(),
        minValue: 0,
        maxValue: 20000,
        onChanged: (frequencyHz) =>
            waveCubit.onFrequencyChanged(frequencyHz / 1000),
      ),

      // Phase Step ----------------------------------------------
      NumericValueSelector(
        label: context.locale.phaseStep,
        help: context.locale.phaseHelp,
        unit: '°',
        value: config.phaseStepDegrees.round(),
        minValue: 0,
        maxValue: 180,
        onChanged: (phaseStep) => waveCubit.onPhaseStepChanged(phaseStep),
      ),
    ];
  }

  @override
  AnimationConfigModel currentConfig(BuildContext context) =>
      context.read<WaveCubit>().state.config;
}
