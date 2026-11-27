import 'package:flutter/material.dart';
import 'package:led_panel/presentation/widgets/option_selector/option_selector_factory.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/configs/animations/crawl/crawl_cubit.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/animation_config_model.dart';
import 'package:led_panel/presentation/widgets/fields/animation_fields/animation_fields.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/numeric_value_selector.dart';

/// Class that builds the crawl fields for the crawl animation configuration.
class CrawlFields extends AnimationFields {
  const CrawlFields();

  @override
  List<Widget> build(
    BuildContext context,
    void Function(AnimationConfigModel) sync,
  ) {
    final crawlCubit = context.watch<CrawlCubit>();
    crawlCubit.stream.listen((state) {
      sync(state.config);
    });
    final config = crawlCubit.state.config;

    return [
      // Direction ----------------------------------------------
      OptionSelectorFactory.crawlDirection(
        context,
        selectedValue: config.direction,
        onChanged: (direction) => crawlCubit.onDirectionChanged(direction),
      ),

      // Speed ----------------------------------------------
      NumericValueSelector<double>(
        label: context.locale.speed,
        help: context.locale.heightSpeedHelp,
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
        onChanged: (speed) => crawlCubit.onSpeedChanged(speed),
      ),

      // Tilt ----------------------------------------------
      NumericValueSelector<int>(
        label: context.locale.tilt,
        help: context.locale.tiltHelp,
        unit: '°',
        value: config.tiltDegrees.round(),
        values: const [-90, -60, -45, -30, -15, 0, 15, 30, 45, 60, 90],
        onChanged: (tilt) => crawlCubit.onTiltChanged(tilt),
      ),
    ];
  }

  @override
  AnimationConfigModel currentConfig(BuildContext context) =>
      context.read<CrawlCubit>().state.config;
}
