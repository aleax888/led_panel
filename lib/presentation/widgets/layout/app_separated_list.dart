import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';

/// Standard page list. Insets travel with each page during tab transitions.
class AppSeparatedList extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry padding;
  final double separatorHeight;
  const AppSeparatedList({
    super.key,
    required this.children,
    this.padding = AppSpacing.tabContentPadding,
    this.separatorHeight = AppSpacing.xxl,
  });

  @override
  Widget build(BuildContext context) => ListView.separated(
    padding: padding,
    itemCount: children.length,
    separatorBuilder: (context, index) => Divider(height: separatorHeight),
    itemBuilder: (context, index) => children[index],
  );
}
