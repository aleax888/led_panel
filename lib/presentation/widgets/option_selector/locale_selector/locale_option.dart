import 'package:flutter/material.dart';
import 'package:led_panel/data/enums/locale_enum.dart';

/// Displays a locale option in a selection dialog.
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
    return ListTile(
      selected: selected,
      leading: ExcludeSemantics(
        child: Text(
          locale.flagEmoji,
          style: TextStyle(
            fontSize: Theme.of(context).textTheme.titleLarge?.fontSize,
          ),
        ),
      ),
      title: Text('${locale.label} (${locale.countryCode})'),
      onTap: onTap,
    );
  }
}
