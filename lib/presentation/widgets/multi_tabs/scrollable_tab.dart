import 'package:flutter/material.dart';

import 'package:led_panel/presentation/widgets/animated_widget_list/animated_widget_list.dart';
import 'package:led_panel/presentation/widgets/no_content_feedback.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';

/// Displays tab content in an animated, scrollable list.
class ScrollableTab extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry padding;

  const ScrollableTab({
    super.key,
    required this.children,
    this.padding = AppSpacing.tabContentPadding,
  });

  @override
  Widget build(BuildContext context) {
    return children.isEmpty
        ? Padding(padding: padding, child: const NoContentFeedback())
        : AnimatedWidgetList(
            padding: padding,
            itemPadding: const EdgeInsets.only(bottom: AppSpacing.md),
            children: children,
          );
  }
}
