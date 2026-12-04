import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_radius.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';
import 'package:led_panel/theme/palettes/app_palette_enum.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:led_panel/utils/extensions/localization_extensions.dart';

/// Displays a palette option in a selection dialog.
class PaletteOption extends StatelessWidget {
  const PaletteOption({
    super.key,
    required this.palette,
    this.selected = false,
    this.onTap,
  });

  final AppPaletteEnum palette;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      selected: selected,
      leading: Container(
        width: AppSizes.avatarMd,
        height: AppSizes.iconMd,
        clipBehavior: .antiAlias,
        decoration: const BoxDecoration(borderRadius: AppRadius.borderRadiusSm),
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
      onTap: onTap,
    );
  }
}
