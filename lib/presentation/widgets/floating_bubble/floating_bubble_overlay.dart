import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';

class FloatingBubbleOverlay extends StatelessWidget {
  final Widget child;
  final Widget bubble;

  const FloatingBubbleOverlay({
    super.key,
    required this.child,
    required this.bubble,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        child,
        Padding(
          padding: MediaQuery.viewInsetsOf(context),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: bubble,
            ),
          ),
        ),
      ],
    );
  }
}
