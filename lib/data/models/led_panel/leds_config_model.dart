import 'package:flutter/material.dart';
import 'package:led_panel/data/enums/dot_shape_enum.dart';

/// Model class representing the configuration for the LED panel's LEDs.
class LedsConfigModel {
  /// The color of the LEDs, represented as a [Color].
  final Color color;

  /// The shape of the LEDs, represented by [DotShapeEnum].
  final DotShapeEnum shape;

  /// Tile size as a fraction of the panel height.
  final double size;
  int get sizePercent => (size * 100).round();

  /// Fraction of the tile width left between adjacent LEDs.
  final double spacing;
  int get spacingPercent => (spacing * 100).round();

  const LedsConfigModel({
    this.color = const Color(0x40D9D9D9),
    this.shape = .circle,
    this.size = 0.04,
    this.spacing = 0.25,
  }) : assert(size > 0 && size <= 1),
       assert(spacing >= 0 && spacing <= 1);

  LedsConfigModel copyWith({
    Color? color,
    DotShapeEnum? shape,
    double? size,
    double? spacing,
  }) {
    return LedsConfigModel(
      color: color ?? this.color,
      shape: shape ?? this.shape,
      size: size ?? this.size,
      spacing: spacing ?? this.spacing,
    );
  }

  factory LedsConfigModel.fromJson(Map<String, dynamic> json) {
    return LedsConfigModel(
      color: json['color'] != null
          ? Color(json['color'] as int)
          : const Color(0x40D9D9D9),
      shape: DotShapeEnum.values.firstWhere(
        (shape) => shape.name == json['shape'],
        orElse: () => .circle,
      ),
      size: (json['size'] as num?)?.toDouble() ?? 0.04,
      spacing: (json['spacing'] as num?)?.toDouble() ?? 0.25,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'color': color.toARGB32(),
      'shape': shape.name,
      'size': size,
      'spacing': spacing,
    };
  }

  bool isEqual(LedsConfigModel other) {
    return color == other.color &&
        shape == other.shape &&
        size == other.size &&
        spacing == other.spacing;
  }
}
