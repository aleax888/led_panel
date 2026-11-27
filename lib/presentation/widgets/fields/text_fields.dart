import 'package:led_panel/presentation/widgets/input_label.dart';
import 'package:flutter/material.dart';
import 'package:led_panel/presentation/widgets/option_selector/option_selector_factory.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/configs/text/text_cubit.dart';
import 'package:led_panel/data/models/led_panel/text_config_model.dart';
import 'package:led_panel/presentation/widgets/color_picker/color_picker_field.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/numeric_value_selector.dart';

/// Class that builds the text fields for the text configuration.
class TextFields {
  const TextFields();

  List<Widget> build(
    BuildContext context,
    FocusNode focusNode,
    void Function(TextConfigModel) sync,
  ) {
    final textCubit = context.watch<TextCubit>();
    textCubit.stream.listen((state) {
      sync(state.config);
    });
    final config = textCubit.state.config;

    return [
      // Message ----------------------------------------------
      InputLabel(
        label: context.locale.text,
        help: context.locale.messageHelp,
        child: TextFormField(
          initialValue: config.message,
          focusNode: focusNode,
          onChanged: (message) => textCubit.onMessageChanged(message),
          onEditingComplete: () => focusNode.unfocus(),
          onTapOutside: (event) => focusNode.unfocus(),
          maxLines: 4,
          minLines: 1,
          decoration: InputDecoration(hintText: context.locale.typeYourMessage),
        ),
      ),

      // Color ----------------------------------------------
      ColorPickerField(
        help: context.locale.textColorHelp,
        color: config.color,
        onChanged: (color) => textCubit.onColorChanged(color),
      ),

      // Font Family ----------------------------------------------
      OptionSelectorFactory.fontFamily(
        context,
        selectedValue: config.fontFamily,
        onChanged: (fontFamily) => textCubit.onFontFamilyChanged(fontFamily),
      ),

      // Font Size ----------------------------------------------
      NumericValueSelector<int>(
        label: context.locale.size,
        help: context.locale.fontSizeHelp,
        unit: '%',
        value: config.fontSizePercent,
        values: const [1, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 120],
        onChanged: (size) => textCubit.onFontSizeChanged(size / 100),
      ),

      // Glow Radius ----------------------------------------------
      NumericValueSelector<int>(
        label: context.locale.glow,
        help: context.locale.glowHelp,
        unit: '%',
        value: config.glowRadiusPercent,
        values: const [0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100],
        onChanged: (radius) => textCubit.onGlowRadiusChanged(radius / 100),
      ),
    ];
  }
}
