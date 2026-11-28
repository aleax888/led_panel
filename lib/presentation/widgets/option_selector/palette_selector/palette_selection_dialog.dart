import 'package:led_panel/theme/palettes/app_palette_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/theme/theme_cubit.dart';
import 'package:led_panel/theme/constants/app_colors.dart';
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
          ListTile(
            selected: palette == selected,
            leading: Icon(
              Icons.circle,
              color: palette.colors
                  .forBrightness(context.theme.brightness)
                  .scheme
                  .primary,
            ),
            title: Text(switch (palette) {
              AppPaletteEnum.classic => context.locale.paletteClassic,
              AppPaletteEnum.ocean => context.locale.paletteOcean,
              AppPaletteEnum.neon => context.locale.paletteNeon,
              AppPaletteEnum.samurai => context.locale.paletteSamurai,
              AppPaletteEnum.aleax => context.locale.paletteAleax,
            }),
            trailing: palette == selected ? const Icon(Icons.check) : null,
            onTap: () => Navigator.pop(context, palette),
          ),
      ],
    );
  }
}
