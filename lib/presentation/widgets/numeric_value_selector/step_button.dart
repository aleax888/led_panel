import 'package:flutter/material.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:led_panel/theme/constants/app_radius.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';

/// Displays a square button for incrementing or decrementing a value.
class StepButton extends StatefulWidget {
  final String symbol;
  final VoidCallback? onPressed;

  const StepButton({super.key, required this.symbol, required this.onPressed});

  @override
  State<StepButton> createState() => _StepButtonState();
}

class _StepButtonState extends State<StepButton> {
  bool get isEnabled => widget.onPressed != null;

  Color get backgroundColor => isEnabled
      ? context.colors.secondaryContainer
      : context.colors.surfaceContainerHighest;

  Color get foregroundColor => isEnabled
      ? context.colors.onSecondaryContainer
      : context.colors.onSurfaceVariant;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onPressed,
      borderRadius: AppRadius.borderRadiusMd,
      child: Container(
        padding: AppSpacing.inputPadding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: AppRadius.borderRadiusMd,
        ),
        child: Text(
          widget.symbol,
          style: context.textTheme.labelLarge?.copyWith(color: foregroundColor),
        ),
      ),
    );
  }
}
