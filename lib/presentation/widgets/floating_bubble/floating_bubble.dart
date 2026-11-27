import 'package:flutter/material.dart';

import 'draggable_bubble_layout.dart';

class FloatingBubble extends StatelessWidget {
  const FloatingBubble({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DraggableBubbleLayout(
      icon: icon,
      tooltip: tooltip,
      onPressed: onPressed,
    );
  }
}
