import 'dart:math' as math;

import 'package:led_panel/data/enums/animation_type_enum.dart';
import 'package:led_panel/data/enums/crawl_direction_enum.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/animation_config_model.dart';
import 'package:led_panel/utils/angle_handler.dart';

/// Model class representing the configuration for a crawl animation.
class CrawlConfigModel extends AnimationConfigModel {
  /// The type of animation, which is set to [AnimationTypeEnum.crawl].
  @override
  final AnimationTypeEnum type = AnimationTypeEnum.crawl;

  /// The perspective of the crawl animation, affecting the 3D effect.
  final double perspective;

  /// The tilt angle of the crawl animation, affecting the direction of the crawl.
  final double tilt;

  /// Milliseconds to travel one panel height.
  final int travelTimeMs;

  /// The direction in which the text crawls, represented by [CrawlTextDirectionEnum].
  final CrawlTextDirectionEnum direction;

  /// Returns the tilt angle in degrees, which is useful for understanding the crawl's orientation in a more intuitive unit.
  double get tiltDegrees => AngleHandler.radiansToDegrees(tilt);

  const CrawlConfigModel({
    this.perspective = 0.0014,
    this.tilt = -0.62,
    this.travelTimeMs = 4000,
    this.direction = .toTop,
  }) : assert(travelTimeMs > 0);

  @override
  CrawlConfigModel copyWith({
    double? perspective,
    double? tilt,
    int? travelTimeMs,
    CrawlTextDirectionEnum? direction,
  }) {
    return CrawlConfigModel(
      perspective: perspective ?? this.perspective,
      tilt: tilt ?? this.tilt,
      travelTimeMs: travelTimeMs ?? this.travelTimeMs,
      direction: direction ?? this.direction,
    );
  }

  /// Returns a new [CrawlConfigModel] with the specified [tilt] while preserving the perceived depth of the animation.
  CrawlConfigModel copyWithPreservedDepth({required double tilt}) {
    const minTilt = 0.001;

    if (tilt.abs() < minTilt) {
      return copyWith(tilt: tilt);
    }

    final oldSin = math.sin(this.tilt).abs();
    final newSin = math.sin(tilt).abs();

    final newPerspective = perspective * oldSin / newSin;

    return copyWith(tilt: tilt, perspective: newPerspective);
  }

  factory CrawlConfigModel.fromJson(Map<String, dynamic> json) {
    return CrawlConfigModel(
      perspective: (json['perspective'] as num?)?.toDouble() ?? 0.0014,
      tilt: (json['tilt'] as num?)?.toDouble() ?? -0.62,
      travelTimeMs: (json['travel_time_ms'] as num?)?.toInt() ?? 4000,
      direction: CrawlTextDirectionEnum.values.firstWhere(
        (e) => e.label == json['direction'],
        orElse: () => .toTop,
      ),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'perspective': perspective,
      'tilt': tilt,
      'travel_time_ms': travelTimeMs,
      'direction': direction.label,
    };
  }

  @override
  bool isEqual(AnimationConfigModel other) {
    return other is CrawlConfigModel &&
        perspective == other.perspective &&
        tilt == other.tilt &&
        travelTimeMs == other.travelTimeMs &&
        direction == other.direction;
  }
}
