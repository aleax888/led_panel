import 'package:led_panel/data/enums/animation_type_enum.dart';
import 'package:led_panel/data/enums/marquee_direction_enum.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/animation_config_model.dart';

/// Model class representing the configuration for a marquee animation.
class MarqueeConfigModel extends AnimationConfigModel {
  /// The type of animation, which is set to [AnimationTypeEnum.marquee].
  @override
  final AnimationTypeEnum type = AnimationTypeEnum.marquee;

  /// Percentage of the panel width traveled per second.
  final double speed;

  /// The direction in which the text scrolls, represented by [MarqueeDirectionEnum].
  final MarqueeDirectionEnum direction;

  const MarqueeConfigModel({this.speed = 25, this.direction = .toLeft})
    : assert(speed >= 0 && speed <= 250);

  @override
  MarqueeConfigModel copyWith({
    double? speed,
    MarqueeDirectionEnum? direction,
  }) {
    return MarqueeConfigModel(
      speed: speed ?? this.speed,
      direction: direction ?? this.direction,
    );
  }

  factory MarqueeConfigModel.fromJson(Map<String, dynamic> json) {
    final previousMs = json['travel_time_ms'] as num?;
    return MarqueeConfigModel(
      speed:
          ((json['speed'] as num?)?.toDouble() ??
                  (json['speed_percent_per_second'] as num?)?.toDouble() ??
                  (previousMs != null && previousMs > 0
                      ? 100000 / previousMs
                      : 25))
              .clamp(0, 250)
              .toDouble(),
      direction: MarqueeDirectionEnum.values.firstWhere(
        (e) => e.label == json['direction'],
        orElse: () => .toLeft,
      ),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {'type': type.name, 'speed': speed, 'direction': direction.label};
  }

  @override
  bool isEqual(AnimationConfigModel other) {
    return other is MarqueeConfigModel &&
        speed == other.speed &&
        direction == other.direction;
  }
}
