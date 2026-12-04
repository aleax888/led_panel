import 'package:flutter/material.dart';
import '../option_surface.dart';
import 'package:led_panel/theme/constants/app_radius.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';

/// Displays a selectable panel animation direction option.
class DirectionSelectorOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;

  const DirectionSelectorOption({
    super.key,
    required this.label,
    required this.icon,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OptionSurface(
      label: label,
      selected: selected,
      onTap: onTap,
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.borderRadiusLg,
      ),
      width: null,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppSpacing.sm,
        children: [
          Icon(icon, size: AppSizes.iconMd),
          Text(label),
        ],
      ),
    );
  }
}
