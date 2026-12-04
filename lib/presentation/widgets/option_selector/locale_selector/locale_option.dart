import 'package:flutter/material.dart';
import '../option_surface.dart';
import 'package:led_panel/data/enums/locale_enum.dart';
import 'package:led_panel/theme/constants/app_radius.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

/// Displays a selectable locale option.
class LocaleOption extends StatelessWidget {
  final LocaleEnum locale;
  final bool selected;
  final VoidCallback? onTap;

  const LocaleOption({
    super.key,
    required this.locale,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OptionSurface(
      label: locale.label,
      selected: selected,
      onTap: onTap,
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.borderRadiusLg,
      ),
      width: null,
      height: null,
      padding: AppSpacing.cardPadding,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.sm,
        children: [
          ExcludeSemantics(
            child: Text(
              locale.flagEmoji,
              style: TextStyle(
                fontSize: context.textTheme.titleLarge?.fontSize,
              ),
            ),
          ),
          Text('${locale.label} (${locale.countryCode})'),
        ],
      ),
    );
  }
}
