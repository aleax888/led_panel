import 'package:flutter/material.dart';
import 'package:led_panel/data/enums/locale_enum.dart';
import 'package:led_panel/presentation/widgets/option_selector/locale_selector/locale_option.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/locale/locale_cubit.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

/// A dialog widget that allows users to select a locale from a list of available locales.
class LocaleSelectionDialog extends StatelessWidget {
  const LocaleSelectionDialog({super.key});

  static Future<void> show(BuildContext context) async {
    final locale = await showDialog<LocaleEnum>(
      context: context,
      builder: (_) => const LocaleSelectionDialog(),
    );

    if (locale != null && context.mounted) {
      await context.read<LocaleCubit>().changeLocaleMode(locale);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = context.select((LocaleCubit cubit) => cubit.state.locale);
    return SimpleDialog(
      title: Text(context.locale.locale),
      children: [
        for (final locale in LocaleEnum.values)
          LocaleOption(
            locale: locale,
            selected: locale == selected,
            onTap: () => Navigator.pop(context, locale),
          ),
      ],
    );
  }
}
