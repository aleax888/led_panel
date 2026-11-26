import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:led_panel/data/enums/dot_shape_enum.dart';
import 'package:led_panel/data/models/led_panel/leds_config_model.dart';

/// Displays a repeating pattern of shapes as background, rendered via a
/// cached tile + ImageShader so the paint cost is O(1) regardless of
/// screen size.
class DotPattern extends StatefulWidget {
  final double panelHeight;
  final LedsConfigModel config;
  const DotPattern({
    super.key,
    required this.panelHeight,
    required this.config,
  });

  @override
  State<DotPattern> createState() => _DotPatternState();
}

class _DotPatternState extends State<DotPattern> {
  int _tileGeneration = 0;
  ui.Image? _tile;
  double? _tileDpr;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final dpr = MediaQuery.of(context).devicePixelRatio;
    if (_tile == null || _tileDpr != dpr) {
      _buildTile(dpr);
    }
  }

  @override
  void didUpdateWidget(covariant DotPattern old) {
    super.didUpdateWidget(old);
    final needsRebuild =
        old.config.size != widget.config.size ||
        old.panelHeight != widget.panelHeight ||
        old.config.spacing != widget.config.spacing ||
        old.config.color != widget.config.color ||
        old.config.shape != widget.config.shape;
    if (needsRebuild) {
      _buildTile(_tileDpr ?? MediaQuery.of(context).devicePixelRatio);
    }
  }

  @override
  void dispose() {
    _tile?.dispose();
    super.dispose();
  }

  Future<void> _buildTile(double dpr) async {
    _tileDpr = dpr;
    final step = widget.config.size * widget.panelHeight;
    final px = (step * dpr).ceil().clamp(1, 4096);

    final center = Offset(px / 2, px / 2);
    // Spacing is the fraction of each tile left between adjacent LEDs.
    final extent = (px / 2 * (1 - widget.config.spacing)).clamp(0.0, px / 2);

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final paint = Paint()..color = widget.config.color;

    canvas.drawPath(_pathFor(widget.config.shape, center, extent), paint);

    final generation = ++_tileGeneration;
    final image = await recorder.endRecording().toImage(px, px);
    if (!mounted || generation != _tileGeneration) {
      image.dispose();
      return;
    }
    final oldTile = _tile;
    setState(() => _tile = image);
    oldTile?.dispose();
  }

  Path _pathFor(DotShapeEnum shape, Offset c, double r) {
    switch (shape) {
      case DotShapeEnum.circle:
        return Path()..addOval(Rect.fromCircle(center: c, radius: r));

      case DotShapeEnum.square:
        return Path()
          ..addRect(Rect.fromCenter(center: c, width: r * 2, height: r * 2));

      case DotShapeEnum.diamond:
        return Path()
          ..moveTo(c.dx, c.dy - r)
          ..lineTo(c.dx + r, c.dy)
          ..lineTo(c.dx, c.dy + r)
          ..lineTo(c.dx - r, c.dy)
          ..close();

      case DotShapeEnum.cross:
        final thickness = r * 0.6;
        return Path()
          ..addRect(Rect.fromCenter(center: c, width: r * 2, height: thickness))
          ..addRect(
            Rect.fromCenter(center: c, width: thickness, height: r * 2),
          );

      case DotShapeEnum.star:
        return _starPath(c, r);

      case DotShapeEnum.heart:
        return _heartPath(c, r);
    }
  }

  Path _starPath(Offset center, double outerRadius, {int points = 5}) {
    final path = Path();
    final innerRadius = outerRadius * 0.5;
    final angleStep = pi / points;
    for (int i = 0; i < points * 2; i++) {
      final radius = i.isEven ? outerRadius : innerRadius;
      final angle = -pi / 2 + i * angleStep;
      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    return path..close();
  }

  Path _heartPath(Offset center, double r) {
    return Path()
      ..moveTo(center.dx, center.dy + r * 0.8)
      ..cubicTo(
        center.dx - r * 1.4,
        center.dy - r * 0.2,
        center.dx - r * 0.5,
        center.dy - r * 1.3,
        center.dx,
        center.dy - r * 0.5,
      )
      ..cubicTo(
        center.dx + r * 0.5,
        center.dy - r * 1.3,
        center.dx + r * 1.4,
        center.dy - r * 0.2,
        center.dx,
        center.dy + r * 0.8,
      )
      ..close();
  }

  @override
  Widget build(BuildContext context) {
    final tile = _tile;
    if (tile == null || widget.panelHeight <= 0 || widget.config.size <= 0) {
      return const SizedBox.shrink();
    }
    return CustomPaint(
      painter: _TiledPatternPainter(
        tile,
        widget.panelHeight * widget.config.size,
      ),
      size: Size.infinite,
    );
  }
}

class _TiledPatternPainter extends CustomPainter {
  final ui.Image tile;
  final double step;
  _TiledPatternPainter(this.tile, this.step);

  @override
  void paint(Canvas canvas, Size size) {
    final shader = ImageShader(
      tile,
      TileMode.repeated,
      TileMode.repeated,
      Matrix4.diagonal3Values(step / tile.width, step / tile.height, 1).storage,
    );
    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
  }

  @override
  bool shouldRepaint(covariant _TiledPatternPainter old) =>
      old.tile != tile || old.step != step;
}
