import 'package:led_panel/theme/palettes/app_palette_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/theme/theme_cubit.dart';
import 'package:led_panel/theme/constants/app_radius.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:led_panel/utils/extensions/localization_extensions.dart';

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
            leading: Container(
              width: AppSizes.avatarMd,
              height: AppSizes.iconMd,
              clipBehavior: .antiAlias,
              decoration: const BoxDecoration(
                borderRadius: AppRadius.borderRadiusSm,
              ),
              foregroundDecoration: BoxDecoration(
                borderRadius: AppRadius.borderRadiusSm,
                border: Border.all(color: context.colors.outline),
              ),
              child: Row(
                crossAxisAlignment: .stretch,
                children: [
                  for (final swatch in palette.colors.swatches)
                    Expanded(child: ColoredBox(color: swatch)),
                ],
              ),
            ),
            title: Text(palette.localizedLabel(context.locale)),
            onTap: () => Navigator.pop(context, palette),
          ),
      ],
    );
  }
}
