import 'package:flutter/material.dart';
import 'package:led_panel/presentation/widgets/layout/app_separated_list.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';

/// Configuration tab using the shared page list layout.
class SeparatedListTab extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry padding;
  const SeparatedListTab({
    super.key,
    required this.children,
    this.padding = AppSpacing.tabContentPadding,
  });

  @override
  Widget build(BuildContext context) =>
      AppSeparatedList(padding: padding, children: children);
}
