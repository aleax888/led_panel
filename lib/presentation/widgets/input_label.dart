import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';

import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';

/// Displays a label above an optional input widget.
class InputLabel extends StatelessWidget {
  final String? help;
  final String label;
  final Widget? child;

  const InputLabel({super.key, this.help, required this.label, this.child});

  @override
  Widget build(BuildContext context) {
    final title = Text(
      label.toUpperCase(),
      style: context.textTheme.labelLarge,
    );
    return Column(
      crossAxisAlignment: .start,
      mainAxisSize: .min,
      spacing: AppSpacing.sm,
      children: [
        if (help == null)
          title
        else
          Tooltip(
            message: help!,
            triggerMode: .tap,
            child: Row(
              mainAxisSize: .min,
              spacing: AppSpacing.xs,
              children: [
                Flexible(child: title),
                Icon(
                  Icons.info_outline,
                  size: AppSizes.iconSm,
                  color: context.theme.iconTheme.color?.withAlpha(100),
                ),
              ],
            ),
          ),
        ?child,
      ],
    );
  }
}
