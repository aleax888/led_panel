import 'package:flutter/widgets.dart';
import 'package:led_panel/presentation/icons/dot_shape_icons.dart';

/// Enum representing different shapes for LED dots.
enum DotShapeEnum {
  /// Circle shape
  circle(label: 'Circle', icon: DotShapeIcons.circle),

  /// Square shape
  square(label: 'Square', icon: DotShapeIcons.square),

  /// Diamond shape
  diamond(label: 'Diamond', icon: DotShapeIcons.diamond),

  /// Star shape
  star(label: 'Star', icon: DotShapeIcons.star),

  /// Cross shape
  cross(label: 'Cross', icon: DotShapeIcons.cross),

  /// Heart shape
  heart(label: 'Heart', icon: DotShapeIcons.heart);

  const DotShapeEnum({required this.label, required this.icon});

  /// The human-readable label for the dot shape.
  final String label;
  /// This label can be used in the UI to represent the shape.
  final IconData icon;
}
