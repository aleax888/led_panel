import 'package:flutter/material.dart';
import '../option_surface.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/localization_extensions.dart';
import 'package:led_panel/data/enums/animation_type_enum.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

import 'package:led_panel/theme/constants/app_sizes.dart';

/// Displays a selectable animation option.
class AnimationOption extends StatelessWidget {
  final AnimationTypeEnum animationType;
  final bool selected;
  final VoidCallback? onTap;

  const AnimationOption({
    super.key,
    required this.animationType,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OptionSurface(
      label: animationType.localizedLabel(context.locale),
      selected: selected,
      onTap: onTap,
      padding: AppSpacing.listItemPadding,
      child: Icon(animationType.icon, size: AppSizes.iconMd),
    );
  }
}
