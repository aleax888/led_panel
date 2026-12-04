import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';

/// Scrolls a single child and fades overflowing edges without assuming a
/// background color. The mask does not affect pointer events or semantics.
class AppFadingScroll extends StatefulWidget {
  final Widget? child;
  final List<Widget>? items;
  final int? initialSelectedIndex;
  final double spacing;
  final Widget Function(BuildContext context, ScrollController controller)?
  scrollableBuilder;
  final Axis axis;
  final double fadeExtent;

  const AppFadingScroll({
    super.key,
    required this.child,
    this.axis = Axis.horizontal,
    this.fadeExtent = AppSizes.scrollFadeExtent,
  }) : items = null,
       initialSelectedIndex = null,
       spacing = 0,
       scrollableBuilder = null,
       assert(fadeExtent >= 0 && fadeExtent < double.infinity);

  /// Wraps a lazy scrollable attached to the supplied controller and axis.
  const AppFadingScroll.builder({
    super.key,
    required Widget Function(BuildContext context, ScrollController controller)
    this.scrollableBuilder,
    this.axis = Axis.horizontal,
    this.fadeExtent = AppSizes.scrollFadeExtent,
  }) : items = null,
       initialSelectedIndex = null,
       spacing = 0,
       child = null,
       assert(fadeExtent >= 0 && fadeExtent < double.infinity);

  /// For small option collections with variable widths. All items are laid out
  /// so an initially offscreen selection can be centered accurately, once only.
  const AppFadingScroll.items({
    super.key,
    required List<Widget> this.items,
    this.initialSelectedIndex,
    this.spacing = 0,
    this.axis = Axis.horizontal,
    this.fadeExtent = AppSizes.scrollFadeExtent,
  }) : child = null,
       scrollableBuilder = null,
       assert(fadeExtent >= 0 && fadeExtent < double.infinity);

  @override
  State<AppFadingScroll> createState() => _AppFadingScrollState();
}

class _AppFadingScrollState extends State<AppFadingScroll> {
  final _controller = ScrollController();
  final _initialItemKey = GlobalKey();
  late final int? _initialSelectedIndex;
  bool _initialAlignmentDone = false;

  void _alignInitialItem() {
    if (_initialAlignmentDone || !mounted || !_controller.hasClients) return;
    final position = _controller.position;
    if (!position.hasContentDimensions) return;
    final target = _initialItemKey.currentContext?.findRenderObject();
    _initialAlignmentDone = true;
    if (target == null) return;
    final viewport = RenderAbstractViewport.of(target);
    final offset = viewport.getOffsetToReveal(target, 0.5).offset;
    position.jumpTo(
      offset.clamp(position.minScrollExtent, position.maxScrollExtent),
    );
  }

  double _before = 0;
  double _after = 0;
  AxisDirection _direction = AxisDirection.right;
  bool _metricsUpdatePending = false;

  @override
  void initState() {
    super.initState();
    _initialSelectedIndex = widget.initialSelectedIndex;
    _controller.addListener(_updateEdges);
    WidgetsBinding.instance.addPostFrameCallback((_) => _alignInitialItem());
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
    if (notification.metrics.axis == widget.axis) {
      _updateEdgesFromMetrics(notification.metrics);
    }
    if (notification.depth == 0 && !_metricsUpdatePending) {
      _metricsUpdatePending = true;
      // Metrics arrive during layout; rebuild the mask after that frame.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _metricsUpdatePending = false;
        _alignInitialItem();
        _updateEdges();
      });
    }
    return false;
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.axis == widget.axis) {
      _updateEdgesFromMetrics(notification.metrics);
    }
    return false;
  }

  void _updateEdgesFromMetrics(ScrollMetrics metrics) {
    final before = metrics.extentBefore;
    final after = metrics.extentAfter;
    final direction = metrics.axisDirection;
    if (_before == before && _after == after && _direction == direction) return;
    setState(() {
      _before = before;
      _after = after;
      _direction = direction;
    });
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
      child: NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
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
              child: widget.items == null
                  ? widget.child
                  : Flex(
                      direction: widget.axis,
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: widget.spacing,
                      children: [
                        for (var i = 0; i < widget.items!.length; i++)
                          KeyedSubtree(
                            key: i == _initialSelectedIndex
                                ? _initialItemKey
                                : null,
                            child: widget.items![i],
                          ),
                      ],
                    ),
            ),
        ),
      ),
    );
  }
}
