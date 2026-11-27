import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:led_panel/data/enums/background_type_enum.dart';
import 'package:led_panel/data/models/led_panel/background_configs/background_config_model.dart';

class RadialGradientConfigModel implements BackgroundConfigModel {
  @override
  BackgroundTypeEnum get type => BackgroundTypeEnum.radialGradient;

  final List<Color> colors;
  final List<double> stops;
  final Alignment center;

  /// Fraction of the shortest side of the panel.
  final double radius;
  static const minRadius = 0.05;
  static const maxRadius = 2.0;

  const RadialGradientConfigModel({
    this.colors = const [Colors.black, Color(0xff9e9e9e)],
    this.stops = const [0.0, 1.0],
    this.center = Alignment.center,
    this.radius = 0.5,
  });

  RadialGradient get gradient => RadialGradient(
    colors: colors,
    stops: stops,
    center: center,
    radius: radius,
  );

  @override
  RadialGradientConfigModel copyWith({
    List<Color>? colors,
    List<double>? stops,
    Alignment? center,
    double? radius,
  }) => RadialGradientConfigModel(
    colors: colors ?? this.colors,
    stops: stops ?? this.stops,
    center: center ?? this.center,
    radius: radius ?? this.radius,
  );

  factory RadialGradientConfigModel.fromJson(Map<String, dynamic> json) {
    const defaults = RadialGradientConfigModel();
    final colors =
        (json['colors'] as List?)?.map((c) => Color(c as int)).toList() ??
        defaults.colors;
    final stops =
        (json['stops'] as List?)?.map((s) => (s as num).toDouble()).toList() ??
        defaults.stops;
    if (colors.length < 2 || colors.length != stops.length) {
      throw const FormatException(
        'A radial gradient needs at least two matching colors and stops.',
      );
    }
    var previous = 0.0;
    for (final stop in stops) {
      if (!stop.isFinite || stop < previous || stop > 1) {
        throw const FormatException(
          'Gradient stops must be ordered and between 0 and 1.',
        );
      }
      previous = stop;
    }
    return RadialGradientConfigModel(
      colors: colors,
      stops: stops,
      center: Alignment(
        (json['centerX'] as num? ?? 0).toDouble().clamp(-1.0, 1.0),
        (json['centerY'] as num? ?? 0).toDouble().clamp(-1.0, 1.0),
      ),
      radius: (json['radius'] as num? ?? defaults.radius).toDouble().clamp(
        minRadius,
        maxRadius,
      ),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'type': type.name,
    'colors': [for (final color in colors) color.toARGB32()],
    'stops': stops,
    'centerX': center.x,
    'centerY': center.y,
    'radius': radius,
  };

  @override
  bool isEqual(BackgroundConfigModel other) =>
      other is RadialGradientConfigModel &&
      listEquals(colors, other.colors) &&
      listEquals(stops, other.stops) &&
      center == other.center &&
      radius == other.radius;
}
