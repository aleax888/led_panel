import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';

/// Scrolls a single child and fades overflowing edges without assuming a
/// background color. The mask does not affect pointer events or semantics.
class AppFadingScroll extends StatefulWidget {
  final Widget? child;
  final Widget Function(BuildContext context, ScrollController controller)?
  scrollableBuilder;
  final Axis axis;
  final double fadeExtent;

  const AppFadingScroll({
    super.key,
    required this.child,
    this.axis = Axis.horizontal,
    this.fadeExtent = AppSizes.scrollFadeExtent,
  }) : scrollableBuilder = null,
       assert(fadeExtent >= 0 && fadeExtent < double.infinity);

  /// Wraps a lazy scrollable attached to the supplied controller and axis.
  const AppFadingScroll.builder({
    super.key,
    required Widget Function(BuildContext context, ScrollController controller)
    this.scrollableBuilder,
    this.axis = Axis.horizontal,
    this.fadeExtent = AppSizes.scrollFadeExtent,
  }) : child = null,
       assert(fadeExtent >= 0 && fadeExtent < double.infinity);

  @override
  State<AppFadingScroll> createState() => _AppFadingScrollState();
}

class _AppFadingScrollState extends State<AppFadingScroll> {
  final _controller = ScrollController();
  double _before = 0;
  double _after = 0;
  AxisDirection _direction = AxisDirection.right;
  bool _metricsUpdatePending = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateEdges);
  }

  void _updateEdges() {
    if (!mounted || !_controller.hasClients) return;
    final position = _controller.position;
    if (!position.hasContentDimensions) return;
    final before = position.extentBefore;
    final after = position.extentAfter;
    final direction = position.axisDirection;
    if (_before == before && _after == after && _direction == direction) return;
    setState(() {
      _before = before;
      _after = after;
      _direction = direction;
    });
  }

  bool _onMetricsChanged(ScrollMetricsNotification notification) {
    if (notification.depth == 0 && !_metricsUpdatePending) {
      _metricsUpdatePending = true;
      // Metrics arrive during layout; rebuild the mask after that frame.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _metricsUpdatePending = false;
        _updateEdges();
      });
    }
    return false;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: _onMetricsChanged,
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (bounds) {
          final horizontal = widget.axis == Axis.horizontal;
          final length = horizontal ? bounds.width : bounds.height;
          final extent = math.min(widget.fadeExtent, length / 2);
          final reversed =
              _direction == AxisDirection.left ||
              _direction == AxisDirection.up;
          final leading = reversed ? _after : _before;
          final trailing = reversed ? _before : _after;
          final start = length > 0 ? math.min(leading, extent) / length : 0.0;
          final end = length > 0 ? math.min(trailing, extent) / length : 0.0;
          return LinearGradient(
            begin: horizontal ? Alignment.centerLeft : Alignment.topCenter,
            end: horizontal ? Alignment.centerRight : Alignment.bottomCenter,
            colors: [
              start > 0 ? Colors.transparent : Colors.white,
              Colors.white,
              Colors.white,
              end > 0 ? Colors.transparent : Colors.white,
            ],
            stops: [0, start, 1 - end, 1],
          ).createShader(bounds);
        },
        child:
            widget.scrollableBuilder?.call(context, _controller) ??
            SingleChildScrollView(
              controller: _controller,
              scrollDirection: widget.axis,
              child: widget.child,
            ),
      ),
    );
  }
}
