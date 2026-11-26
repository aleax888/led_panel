import 'package:led_panel/data/enums/animation_type_enum.dart';
import 'package:led_panel/data/enums/marquee_direction_enum.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/animation_config_model.dart';

/// Model class representing the configuration for a marquee animation.
class MarqueeConfigModel extends AnimationConfigModel {
  /// The type of animation, which is set to [AnimationTypeEnum.marquee].
  @override
  final AnimationTypeEnum type = AnimationTypeEnum.marquee;

  /// Milliseconds to travel one panel width.
  final int travelTimeMs;

  /// The direction in which the text scrolls, represented by [MarqueeDirectionEnum].
  final MarqueeDirectionEnum direction;

  const MarqueeConfigModel({this.travelTimeMs = 4000, this.direction = .toLeft})
    : assert(travelTimeMs > 0);

  @override
  MarqueeConfigModel copyWith({
    int? travelTimeMs,
    MarqueeDirectionEnum? direction,
  }) {
    return MarqueeConfigModel(
      travelTimeMs: travelTimeMs ?? this.travelTimeMs,
      direction: direction ?? this.direction,
    );
  }

  factory MarqueeConfigModel.fromJson(Map<String, dynamic> json) {
    return MarqueeConfigModel(
      travelTimeMs: (json['travel_time_ms'] as num?)?.toInt() ?? 4000,
      direction: MarqueeDirectionEnum.values.firstWhere(
        (e) => e.label == json['direction'],
        orElse: () => .toLeft,
      ),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'travel_time_ms': travelTimeMs,
      'direction': direction.label,
    };
  }

  @override
  bool isEqual(AnimationConfigModel other) {
    return other is MarqueeConfigModel &&
        travelTimeMs == other.travelTimeMs &&
        direction == other.direction;
  }
}
