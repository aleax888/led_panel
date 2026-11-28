import 'package:flutter/material.dart';
import 'package:led_panel/data/models/led_panel/background_configs/image_config_model.dart';
import 'package:led_panel/presentation/widgets/input_label.dart';
import 'package:led_panel/presentation/widgets/led_panel/backgrounds/image_background.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/numeric_value_selector.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

class ImageFrameEditor extends StatelessWidget {
  const ImageFrameEditor({
    super.key,
    required this.config,
    required this.onAlignmentChanged,
    required this.onZoomChanged,
    required this.onOpacityChanged,
  });

  final ImageConfigModel config;
  final ValueChanged<Alignment> onAlignmentChanged;
  final ValueChanged<double> onZoomChanged;
  final ValueChanged<double> onOpacityChanged;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    return Column(
      spacing: AppSpacing.md,
      children: [
        InputLabel(
          label: context.locale.imageFraming,
          help: context.locale.imageFramingHelp,
          child: AspectRatio(
            aspectRatio: screen.height / screen.width,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = constraints.biggest;
                final point = config.alignment.alongSize(size);
                void select(Offset local) => onAlignmentChanged(
                  Alignment(
                    (2 * local.dx / size.width - 1).clamp(-1, 1),
                    (2 * local.dy / size.height - 1).clamp(-1, 1),
                  ),
                );
                return GestureDetector(
                  onTapUp: (event) => select(event.localPosition),
                  onHorizontalDragStart: (event) => select(event.localPosition),
                  onHorizontalDragUpdate: (event) =>
                      select(event.localPosition),
                  onVerticalDragStart: (event) => select(event.localPosition),
                  onVerticalDragUpdate: (event) => select(event.localPosition),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ImageBackground(config: config),
                      Positioned(
                        left: point.dx - 12,
                        top: point.dy - 12,
                        child: const Icon(
                          Icons.my_location,
                          size: 24,
                          color: Colors.white,
                          shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        NumericValueSelector<int>(
          label: context.locale.imageZoom,
          unit: '%',
          value: (config.zoom * 100).round(),
          values: const [100, 125, 150, 200, 300, 400],
          onChanged: (v) => onZoomChanged(v / 100),
        ),
        NumericValueSelector<int>(
          label: context.locale.imageOpacity,
          unit: '%',
          value: (config.opacity * 100).round(),
          values: const [0, 25, 50, 75, 100],
          onChanged: (v) => onOpacityChanged(v / 100),
        ),
      ],
    );
  }
}
