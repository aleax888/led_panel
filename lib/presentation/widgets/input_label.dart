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
    return Column(
      crossAxisAlignment: .start,
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.sm,
      children: [
        if (help == null)
          Text(label, style: context.textTheme.labelLarge)
        else
          Tooltip(
            message: help!,
            triggerMode: .tap,
            child: Row(
              mainAxisSize: .min,
              spacing: AppSpacing.xs,
              children: [
                Flexible(
                  child: Text(label, style: context.textTheme.labelLarge),
                ),
                const Icon(Icons.info_outline, size: AppSizes.iconSm),
              ],
            ),
          ),
        ?child,
      ],
    );
  }
}
