import 'package:flutter/material.dart';
import '../option_surface.dart';
import 'package:led_panel/utils/extensions/localization_extensions.dart';
import 'package:led_panel/data/enums/background_type_enum.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

/// Displays a selectable background option.
class BackgroundOption extends StatelessWidget {
  final BackgroundTypeEnum backgroundType;
  final bool selected;
  final VoidCallback? onTap;

  const BackgroundOption({
    super.key,
    required this.backgroundType,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OptionSurface(
      label: backgroundType.localizedLabel(context.locale),
      selected: selected,
      onTap: onTap,
      child: Icon(backgroundType.icon, size: AppSizes.iconMd),
    );
  }
}
