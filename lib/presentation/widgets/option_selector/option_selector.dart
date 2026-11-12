import 'package:flutter/material.dart';
import 'package:led_panel/presentation/widgets/layout/app_fading_scroll.dart';
import 'package:led_panel/presentation/widgets/input_label.dart';
import 'package:led_panel/presentation/widgets/option_selector/option_selector_layout_enum.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';

typedef SelectorOptionBuilder<T> =
    Widget Function(
      BuildContext context,
      T value,
      bool selected,
      VoidCallback? onTap,
    );

/// Builds a controlled selector while delegating each option's appearance.
class OptionSelector<T> extends StatelessWidget {
  final List<T> options;
  final T selectedValue;
  final ValueChanged<T>? onChanged;
  final SelectorOptionBuilder<T> optionBuilder;
  final String? label;
  final OptionSelectorLayoutEnum layout;

  const OptionSelector({
    super.key,
    required this.options,
    required this.selectedValue,
    required this.optionBuilder,
    this.onChanged,
    this.label,
    this.layout = OptionSelectorLayoutEnum.scrollable,
  });

  Widget _buildOption(BuildContext context, T value) {
    final callback = onChanged;
    return optionBuilder(
      context,
      value,
      value == selectedValue,
      callback == null ? null : () => callback(value),
    );
  }

  @override
  Widget build(BuildContext context) {
    final child = SizedBox(
      height: layout == OptionSelectorLayoutEnum.expanded
          ? AppSizes.avatarMd
          : AppSizes.avatarLg,
      child: switch (layout) {
        OptionSelectorLayoutEnum.scrollable => AppFadingScroll.builder(
          scrollableBuilder: (context, controller) => ListView.separated(
            controller: controller,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            itemCount: options.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
            itemBuilder: (context, index) =>
                _buildOption(context, options[index]),
          ),
        ),
        OptionSelectorLayoutEnum.expanded => Row(
          spacing: AppSpacing.md,
          children: [
            for (final value in options)
              Expanded(child: _buildOption(context, value)),
          ],
        ),
      },
    );
    final selectorLabel = label;
    return selectorLabel == null
        ? child
        : InputLabel(label: selectorLabel, child: child);
  }
}
