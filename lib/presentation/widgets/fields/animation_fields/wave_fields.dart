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
      NumericValueSelector<int>(
        label: context.locale.amplitude,
        help: context.locale.amplitudeHelp,
        unit: '%',
        value: config.amplitudePercent,
        values: const [0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100],
        onChanged: (amplitude) => waveCubit.onAmplitudeChanged(amplitude / 100),
      ),

      // Frequency ----------------------------------------------
      NumericValueSelector<double>(
        label: context.locale.waveFrequency,
        help: context.locale.frequencyHelp,
        unit: 'Hz',
        value: config.frequencyHz,
        values: const [
          0.0,
          2.0,
          4.0,
          6.0,
          8.0,
          10.0,
          12.0,
          14.0,
          16.0,
          18.0,
          20.0,
        ],
        onChanged: (frequencyHz) => waveCubit.onFrequencyChanged(frequencyHz),
      ),

      // Phase Step ----------------------------------------------
      NumericValueSelector<int>(
        label: context.locale.phaseStep,
        help: context.locale.phaseHelp,
        unit: '°',
        value: config.phaseStepDegrees.round(),
        values: const [0, 15, 30, 45, 60, 90, 120, 135, 150, 165, 180],
        onChanged: (phaseStep) => waveCubit.onPhaseStepChanged(phaseStep),
      ),
    ];
  }

  @override
  AnimationConfigModel currentConfig(BuildContext context) =>
      context.read<WaveCubit>().state.config;
}
