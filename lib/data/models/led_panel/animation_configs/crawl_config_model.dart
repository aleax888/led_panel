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

  /// Percentage of the panel height traveled per second.
  final double speed;

  /// The direction in which the text crawls, represented by [CrawlTextDirectionEnum].
  final CrawlTextDirectionEnum direction;

  /// Returns the tilt angle in degrees, which is useful for understanding the crawl's orientation in a more intuitive unit.
  double get tiltDegrees => AngleHandler.radiansToDegrees(tilt);

  const CrawlConfigModel({
    this.perspective = 0.0014,
    this.tilt = -0.62,
    this.speed = 25,
    this.direction = .toTop,
  }) : assert(speed >= 0 && speed <= 250);

  @override
  CrawlConfigModel copyWith({
    double? perspective,
    double? tilt,
    double? speed,
    CrawlTextDirectionEnum? direction,
  }) {
    return CrawlConfigModel(
      perspective: perspective ?? this.perspective,
      tilt: tilt ?? this.tilt,
      speed: speed ?? this.speed,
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
    final previousMs = json['travel_time_ms'] as num?;
    return CrawlConfigModel(
      perspective: (json['perspective'] as num?)?.toDouble() ?? 0.0014,
      tilt: (json['tilt'] as num?)?.toDouble() ?? -0.62,
      speed:
          ((json['speed'] as num?)?.toDouble() ??
                  (json['speed_percent_per_second'] as num?)?.toDouble() ??
                  (previousMs != null && previousMs > 0
                      ? 100000 / previousMs
                      : 25))
              .clamp(0, 250)
              .toDouble(),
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
      'speed': speed,
      'direction': direction.label,
    };
  }

  @override
  bool isEqual(AnimationConfigModel other) {
    return other is CrawlConfigModel &&
        perspective == other.perspective &&
        tilt == other.tilt &&
        speed == other.speed &&
        direction == other.direction;
  }
}
