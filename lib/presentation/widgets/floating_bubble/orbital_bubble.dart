import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_durations.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

import 'draggable_bubble_layout.dart';

class BubbleMoon {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const BubbleMoon({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });
}

class OrbitalBubble extends StatefulWidget {
  const OrbitalBubble({
    super.key,
    this.icon = Icons.more_horiz,
    required this.tooltip,
    required this.moons,
  });

  final IconData icon;
  final String tooltip;
  final List<BubbleMoon> moons;

  @override
  State<OrbitalBubble> createState() => _OrbitalBubbleState();
}

class _OrbitalBubbleState extends State<OrbitalBubble> {
  static const _actionSize = AppSizes.buttonHeightMd;
  bool _expanded = false;

  void _close() {
    if (_expanded) setState(() => _expanded = false);
  }

  void _select(BubbleMoon moon) {
    _close();
    moon.onPressed();
  }

  // Try a fan facing inward, then rotate it toward the free vertical space.
  List<Offset>? _orbit(Size size, Offset center) {
    final count = widget.moons.length;
    final side = center.dx < size.width / 2 ? 1 : -1;
    final vertical = center.dy < size.height / 2 ? 1 : -1;
    const gap = AppSpacing.sm;
    for (final tilt in [0.0, vertical * math.pi / 4]) {
      const sweep = math.pi / 2;
      final step = count > 1 ? sweep / (count - 1) : 0.0;
      // Separate even the square touch targets of diagonal neighbors.
      final radius = math.max(
        (AppSizes.buttonHeightLg + _actionSize) / 2 * math.sqrt2 + gap,
        count > 1
            ? (_actionSize * math.sqrt2 + gap) / (2 * math.sin(step / 2))
            : 0.0,
      );
      final centers = List.generate(count, (i) {
        final angle = tilt + (count > 1 ? i * step - sweep / 2 : 0);
        return center +
            Offset(side * radius * math.cos(angle), radius * math.sin(angle));
      });
      final bounds = (Offset.zero & size).deflate(_actionSize / 2);
      if (centers.every(
        (p) =>
            p.dx >= bounds.left &&
            p.dx <= bounds.right &&
            p.dy >= bounds.top &&
            p.dy <= bounds.bottom,
      )) {
        return centers;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final closeLabel = MaterialLocalizations.of(context).closeButtonTooltip;
    return DraggableBubbleLayout(
      icon: _expanded ? Icons.close : widget.icon,
      tooltip: _expanded ? closeLabel : widget.tooltip,
      onPressed: widget.moons.isEmpty
          ? null
          : () => setState(() => _expanded = !_expanded),
      onDragStart: _close,
      builder: (size, center, button) {
        return TweenAnimationBuilder<double>(
          tween: Tween(end: _expanded ? 1 : 0),
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : AppDurations.medium,
          curve: Curves.easeOutCubic,
          builder: (context, progress, _) {
            final centers = progress > 0 ? _orbit(size, center) : null;
            return Stack(
              fit: StackFit.expand,
              children: [
                if (_expanded)
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _close,
                  ),
                if (centers != null)
                  for (var i = 0; i < centers.length; i++)
                    Positioned.fromRect(
                      rect: Rect.fromCenter(
                        center: Offset.lerp(center, centers[i], progress)!,
                        width: _actionSize,
                        height: _actionSize,
                      ),
                      child: IgnorePointer(
                        ignoring: !_expanded,
                        child: Opacity(
                          opacity: progress,
                          child: FloatingActionButton.small(
                            heroTag: null,
                            backgroundColor: context.colors.secondaryContainer,
                            foregroundColor: context.colors.onSecondaryContainer,
                            shape: const CircleBorder(),
                            tooltip: widget.moons[i].tooltip,
                            onPressed: () => _select(widget.moons[i]),
                            child: Icon(widget.moons[i].icon),
                          ),
                        ),
                      ),
                    ),
                button,
                if (progress > 0 && centers == null)
                  IgnorePointer(
                    ignoring: !_expanded,
                    child: Opacity(
                      opacity: progress,
                      child: Center(
                        child: Card(
                          child: ListView(
                            shrinkWrap: true,
                            children: [
                              for (final moon in widget.moons)
                                ListTile(
                                  leading: Icon(moon.icon),
                                  title: Text(moon.tooltip),
                                  onTap: () => _select(moon),
                                ),
                              ListTile(
                                leading: const Icon(Icons.close),
                                title: Text(closeLabel),
                                onTap: _close,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}
