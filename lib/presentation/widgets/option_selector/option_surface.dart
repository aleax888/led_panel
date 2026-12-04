import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

/// Marco compartido por las opciones de idioma, tipografía y configuración.
class OptionSurface extends StatelessWidget {
  const OptionSurface({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    required this.child,
    this.shape = const CircleBorder(),
    this.width = AppSizes.avatarLg,
    this.height = AppSizes.avatarLg,
    this.padding = EdgeInsets.zero,
    this.textStyle,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Widget child;
  final OutlinedBorder shape;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry padding;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foreground = selected ? colors.onTertiaryContainer : colors.onSurface;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: SizedBox(
        width: width,
        height: height,
        child: Material(
          color: selected
              ? colors.tertiaryContainer
              : colors.surfaceContainerLow,
          textStyle: (textStyle ?? context.textTheme.labelLarge)?.copyWith(
            color: foreground,
          ),
          clipBehavior: Clip.antiAlias,
          shape: shape.copyWith(
            side: BorderSide(
              color: selected ? colors.outline : colors.outlineVariant,
              width: selected
                  ? AppSizes.borderWidthThick
                  : AppSizes.borderWidthThin,
            ),
          ),
          child: InkWell(
            customBorder: shape,
            onTap: onTap,
            child: Padding(
              padding: padding,
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: IconTheme.merge(
                  data: IconThemeData(color: foreground),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
