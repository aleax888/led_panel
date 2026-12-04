import 'package:flutter/material.dart';
import '../option_surface.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/localization_extensions.dart';
import 'package:led_panel/data/enums/dot_shape_enum.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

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
    return OptionSurface(
      label: shape.localizedLabel(context.locale),
      selected: selected,
      onTap: onTap,
      padding: AppSpacing.listItemPadding,
      child: Icon(shape.icon),
    );
  }
}
