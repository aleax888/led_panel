import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:led_panel/data/models/led_panel/background_configs/radial_gradient_config_model.dart';
import 'package:led_panel/presentation/widgets/gradient_editor/gradient_editor.dart';
import 'package:led_panel/presentation/widgets/gradient_editor/gradient_stop.dart';
import 'package:led_panel/presentation/widgets/input_label.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/numeric_value_selector.dart';
import 'package:led_panel/theme/constants/app_radius.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

class RadialGradientEditor extends StatelessWidget {
  final RadialGradientConfigModel config;
  final ValueChanged<RadialGradientConfigModel> onChanged;

  const RadialGradientEditor({
    super.key,
    required this.config,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.md,
    children: [
      InputLabel(
        label: context.locale.backgroundRadialGradient,
        help: context.locale.radialCenterHelp,
        child: _CenterPicker(
          config: config,
          onChanged: (center) => onChanged(config.copyWith(center: center)),
        ),
      ),
      GradientEditor(
        stops: [
          for (final (index, color) in config.colors.indexed)
            GradientStop(
              position: (config.stops[index] * 100).round(),
              color: color,
            ),
        ],
        onChanged: (stops) => onChanged(
          config.copyWith(
            colors: [for (final stop in stops) stop.color],
            stops: [for (final stop in stops) stop.position / 100],
          ),
        ),
      ),
      NumericValueSelector<int>(
        label: context.locale.gradientRadius,
        unit: '%',
        value: (config.radius * 100).round(),
        values: const [5, 25, 50, 75, 100, 125, 150, 175, 200],
        onChanged: (value) => onChanged(config.copyWith(radius: value / 100)),
      ),
    ],
  );
}

class _CenterPicker extends StatelessWidget {
  final RadialGradientConfigModel config;
  final ValueChanged<Alignment> onChanged;

  const _CenterPicker({required this.config, required this.onChanged});

  void _move(double x, double y) =>
      onChanged(Alignment(x.clamp(-1.0, 1.0), y.clamp(-1.0, 1.0)));

  @override
  Widget build(BuildContext context) {
    final center = config.center;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () =>
            _move(center.x - 0.05, center.y),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () =>
            _move(center.x + 0.05, center.y),
        const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
            _move(center.x, center.y - 0.05),
        const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
            _move(center.x, center.y + 0.05),
      },
      child: Focus(
        child: AspectRatio(
          aspectRatio: 2,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final size = constraints.biggest;
              final point = center.alongSize(size);
              void pick(Offset local) => _move(
                2 * local.dx / size.width - 1,
                2 * local.dy / size.height - 1,
              );
              return Semantics(
                label: context.locale.radialCenterHelp,
                value:
                    '${((center.x + 1) * 50).round()}%, ${((center.y + 1) * 50).round()}%',
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapUp: (event) => pick(event.localPosition),
                  // Match the drag thresholds of the surrounding tab and list.
                  onHorizontalDragStart: (event) => pick(event.localPosition),
                  onHorizontalDragUpdate: (event) => pick(event.localPosition),
                  onVerticalDragStart: (event) => pick(event.localPosition),
                  onVerticalDragUpdate: (event) => pick(event.localPosition),
                  child: Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      gradient: config.gradient,
                      borderRadius: AppRadius.borderRadiusLg,
                    ),
                    foregroundDecoration: BoxDecoration(
                      borderRadius: AppRadius.borderRadiusLg,
                      border: Border.all(
                        color: Focus.of(context).hasFocus
                            ? context.colors.primary
                            : context.colors.outline,
                        width: AppSizes.borderWidthThick,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          left: point.dx - AppSizes.iconMd / 2,
                          top: point.dy - AppSizes.iconMd / 2,
                          child: const Icon(
                            Icons.my_location,
                            size: AppSizes.iconMd,
                            color: Colors.white,
                            shadows: [
                              Shadow(color: Colors.black, blurRadius: 3),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
