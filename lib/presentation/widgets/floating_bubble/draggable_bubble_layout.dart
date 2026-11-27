import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_durations.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';

class DraggableBubbleLayout extends StatefulWidget {
  const DraggableBubbleLayout({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.onDragStart,
    this.builder,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final VoidCallback? onDragStart;
  final Widget Function(Size size, Offset center, Widget button)? builder;

  @override
  State<DraggableBubbleLayout> createState() => _DraggableBubbleLayoutState();
}

class _DraggableBubbleLayoutState extends State<DraggableBubbleLayout> {
  Alignment _alignment = const Alignment(1, 0.5);
  bool _dragging = false;

  void _dock() {
    setState(() {
      _dragging = false;
      _alignment = Alignment(_alignment.x < 0 ? -1 : 1, _alignment.y);
    });
  }

  @override
  Widget build(BuildContext context) {
    const diameter = AppSizes.buttonHeightLg;
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final travel = Size(size.width - diameter, size.height - diameter);
        return TweenAnimationBuilder<Alignment>(
          tween: AlignmentTween(end: _alignment),
          duration: _dragging || MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : AppDurations.fast,
          curve: Curves.easeOut,
          child: GestureDetector(
            onPanStart: (_) {
              widget.onDragStart?.call();
              setState(() => _dragging = true);
            },
            onPanUpdate: (details) {
              final dx = travel.width > 0
                  ? 2 * details.delta.dx / travel.width
                  : 0.0;
              final dy = travel.height > 0
                  ? 2 * details.delta.dy / travel.height
                  : 0.0;
              setState(
                () => _alignment = Alignment(
                  (_alignment.x + dx).clamp(-1.0, 1.0),
                  (_alignment.y + dy).clamp(-1.0, 1.0),
                ),
              );
            },
            onPanEnd: (_) => _dock(),
            onPanCancel: _dock,
            child: SizedBox.square(
              dimension: diameter,
              child: FloatingActionButton(
                heroTag: null,
                shape: const CircleBorder(),
                tooltip: widget.tooltip,
                onPressed: widget.onPressed,
                child: Icon(widget.icon),
              ),
            ),
          ),
          builder: (context, alignment, child) {
            final button = Align(alignment: alignment, child: child);
            final center =
                alignment.alongSize(travel) +
                const Offset(diameter / 2, diameter / 2);
            return widget.builder?.call(size, center, button) ?? button;
          },
        );
      },
    );
  }
}
