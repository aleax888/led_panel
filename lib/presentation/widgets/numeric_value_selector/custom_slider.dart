import 'package:flutter/material.dart';

import 'package:led_panel/theme/constants/app_sizes.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

/// Each stop occupies one slot. Values between stops interpolate within the slot.
class CustomSlider<T extends num> extends StatelessWidget {
  const CustomSlider({
    super.key,
    required this.values,
    required this.value,
    required this.onChanged,
  });

  final List<T> values;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    // Thumb position ----------------------------------------------
    final upper = values.indexWhere((stop) => stop >= value);
    final position = upper <= 0
        ? 0.0
        : upper -
              1 +
              (value - values[upper - 1]) / (values[upper] - values[upper - 1]);
    final last = values.length - 1;
    final fraction = last == 0 ? 0.0 : position / last;
    final colors = context.colors;
    const markerRadius = AppSizes.sliderTrackHeight / 2 + AppSpacing.xxs;
    const outerRadius = markerRadius + AppSpacing.xxs;

    // Accessibility ----------------------------------------------
    return Semantics(
      slider: true,
      value: value.toString(),
      increasedValue: position < last
          ? values[position.floor() + 1].toString()
          : null,
      decreasedValue: position > 0
          ? values[position.ceil() - 1].toString()
          : null,
      excludeSemantics: true,
      onIncrease: position < last
          ? () => onChanged(values[position.floor() + 1])
          : null,
      onDecrease: position > 0
          ? () => onChanged(values[position.ceil() - 1])
          : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.sliderThumbRadius,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Tap and drag selection ----------------------------------------------
            final rtl = Directionality.of(context) == TextDirection.rtl;
            void select(double dx) {
              if (constraints.maxWidth == 0) return;
              final x = (dx / constraints.maxWidth).clamp(0.0, 1.0);
              final stop = values[((rtl ? 1 - x : x) * last).round()];
              if (stop != value) onChanged(stop);
            }

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: (event) => select(event.localPosition.dx),
              onHorizontalDragStart: (event) => select(event.localPosition.dx),
              onHorizontalDragUpdate: (event) => select(event.localPosition.dx),
              child: SizedBox(
                height: kMinInteractiveDimension,
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    // Track ----------------------------------------------
                    LinearProgressIndicator(
                      value: fraction,
                      minHeight: AppSizes.sliderTrackHeight,
                      color: colors.primary,
                      backgroundColor: colors.surfaceContainerHighest,
                    ),

                    // Stop markers ----------------------------------------------
                    for (var i = 0; i <= last; i++)
                      PositionedDirectional(
                        start:
                            (last == 0 ? 0 : i / last) * constraints.maxWidth -
                            outerRadius,
                        child: CircleAvatar(
                          radius: outerRadius,
                          backgroundColor: colors.surface,
                          child: CircleAvatar(
                            radius: markerRadius,
                            backgroundColor: colors.outline,
                          ),
                        ),
                      ),

                    // Thumb ----------------------------------------------
                    PositionedDirectional(
                      start:
                          fraction * constraints.maxWidth -
                          AppSizes.sliderThumbRadius,
                      child: CircleAvatar(
                        radius: AppSizes.sliderThumbRadius,
                        backgroundColor: colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
