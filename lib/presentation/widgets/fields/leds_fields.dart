import 'package:flutter/material.dart';
import 'package:led_panel/presentation/widgets/option_selector/option_selector_factory.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/configs/leds/leds_cubit.dart';
import 'package:led_panel/data/models/led_panel/leds_config_model.dart';
import 'package:led_panel/presentation/widgets/color_picker/color_picker_field.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/numeric_value_selector.dart';

/// Class that builds the LED fields for the LED configuration.
class LedsFields {
  const LedsFields();

  List<Widget> build(
    BuildContext context,
    void Function(LedsConfigModel) sync,
  ) {
    final ledsCubit = context.watch<LedsCubit>();
    ledsCubit.stream.listen((state) {
      sync(state.config);
    });
    final config = ledsCubit.state.config;

    return [
      // Color ----------------------------------------------
      ColorPickerField(
        label: context.locale.leds,
        help: context.locale.ledColorHelp,
        color: config.color,
        alpha: 64,
        onChanged: (color) => ledsCubit.onColorChanged(color),
      ),

      // Shape ----------------------------------------------
      OptionSelectorFactory.shape(
        context,
        selectedValue: config.shape,
        onChanged: (shape) => ledsCubit.onShapeChanged(shape),
      ),

      // Size ----------------------------------------------
      NumericValueSelector<int>(
        label: context.locale.ledsSize,
        help: context.locale.ledSizeHelp,
        unit: '%',
        value: config.sizePercent,
        values: const [1, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100],
        onChanged: (size) => ledsCubit.onSizeChanged(size / 100),
      ),

      // Padding ----------------------------------------------
      NumericValueSelector<int>(
        label: context.locale.ledsSpacing,
        help: context.locale.spacingHelp,
        unit: '%',
        value: config.spacingPercent,
        values: const [0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100],
        onChanged: (spacing) => ledsCubit.onSpacingChanged(spacing / 100),
      ),
    ];
  }
}
