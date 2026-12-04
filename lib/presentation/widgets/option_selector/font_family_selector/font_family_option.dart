import 'package:flutter/material.dart';
import '../option_surface.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

/// Displays a selectable font family option.
class FontFamilyOption extends StatelessWidget {
  final String fontFamily;
  final bool selected;
  final VoidCallback? onTap;

  const FontFamilyOption({
    super.key,
    required this.fontFamily,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OptionSurface(
      label: fontFamily,
      selected: selected,
      onTap: onTap,
      textStyle: context.textTheme.headlineLarge?.copyWith(
        fontFamily: fontFamily,
      ),
      child: const Text('Aa'),
    );
  }
}
