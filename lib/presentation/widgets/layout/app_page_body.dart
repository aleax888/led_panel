import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';

/// Owns system insets and top spacing; scrollables own their content insets.
class AppPageBody extends StatelessWidget {
  final Widget child;
  const AppPageBody({super.key, required this.child});

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.only(top: AppSpacing.pageTopSpacing),
      child: child,
    ),
  );
}

/// Aligns fixed content without narrowing the viewport of adjacent scrollables.
class AppPageInset extends StatelessWidget {
  final Widget child;
  const AppPageInset({super.key, required this.child});

  @override
  Widget build(BuildContext context) =>
      Padding(padding: AppSpacing.pageHorizontalPadding, child: child);
}
