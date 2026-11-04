import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/localization_extensions.dart';
import 'package:led_panel/data/enums/dot_shape_enum.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

import 'package:led_panel/theme/constants/app_sizes.dart';

/// Displays a selectable shape option.
class ShapeOption extends StatelessWidget {
  final DotShapeEnum shape;
  final bool selected;
  final VoidCallback? onTap;

  const ShapeOption({
    super.key,
    required this.shape,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: shape.localizedLabel(context.locale),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSizes.avatarLg),
        child: Container(
          width: AppSizes.avatarLg,
          height: AppSizes.avatarLg,
          padding: AppSpacing.listItemPadding,
          decoration: BoxDecoration(
            color: context.colors.surface,
            shape: .circle,
            border: Border.all(
              color: selected ? context.colors.primary : context.colors.outline,
              width: selected
                  ? AppSizes.borderWidthThick
                  : AppSizes.borderWidthThin,
            ),
          ),
          clipBehavior: .antiAlias,
          child: Icon(
            shape.icon,
            color: selected ? context.colors.primary : context.colors.onSurface,
          ),
        ),
      ),
    );
  }
}
