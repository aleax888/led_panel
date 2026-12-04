import 'package:led_panel/theme/palettes/app_palette_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/theme/theme_cubit.dart';
import 'package:led_panel/presentation/widgets/option_selector/palette_selector/palette_option.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

class PaletteSelectionDialog extends StatelessWidget {
  const PaletteSelectionDialog({super.key});

  static Future<void> show(BuildContext context) async {
    final palette = await showDialog<AppPaletteEnum>(
      context: context,
      builder: (_) => const PaletteSelectionDialog(),
    );
    if (palette != null && context.mounted) {
      await context.read<ThemeCubit>().selectPalette(palette);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = context.select((ThemeCubit cubit) => cubit.state.palette);
    return SimpleDialog(
      title: Text(context.locale.colorPalette),
      children: [
        for (final palette in AppPaletteEnum.values)
          PaletteOption(
            palette: palette,
            selected: palette == selected,
            onTap: () => Navigator.pop(context, palette),
          ),
      ],
    );
  }
}
