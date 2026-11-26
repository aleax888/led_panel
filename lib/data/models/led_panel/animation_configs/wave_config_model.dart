import 'package:led_panel/data/enums/animation_type_enum.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/animation_config_model.dart';
import 'package:led_panel/utils/angle_handler.dart';

/// Model class representing the configuration for a wave animation.
class WaveConfigModel extends AnimationConfigModel {
  /// The type of animation, which is set to [AnimationTypeEnum.wave].
  @override
  final AnimationTypeEnum type = AnimationTypeEnum.wave;

  /// Amplitude as a fraction of the resolved font size.
  final double amplitude;
  int get amplitudePercent => (amplitude * 100).round();

  /// Milliseconds per oscillation. Zero freezes the wave.
  final int periodMs;

  /// The phase step of the wave animation, affecting the speed of the wave's movement.
  final double phaseStep;

  /// Returns the phase step in degrees, which is useful for understanding the wave's movement in a more intuitive unit.
  double get phaseStepDegrees => AngleHandler.radiansToDegrees(phaseStep);

  const WaveConfigModel({
    this.amplitude = 0.12,
    this.periodMs = 1571,
    this.phaseStep = 0.65,
  }) : assert(amplitude >= 0 && amplitude <= 1),
       assert(periodMs >= 0);

  @override
  WaveConfigModel copyWith({
    double? amplitude,
    int? periodMs,
    double? phaseStep,
  }) {
    return WaveConfigModel(
      amplitude: amplitude ?? this.amplitude,
      periodMs: periodMs ?? this.periodMs,
      phaseStep: phaseStep ?? this.phaseStep,
    );
  }

  factory WaveConfigModel.fromJson(Map<String, dynamic> json) {
    return WaveConfigModel(
      amplitude: (json['amplitude'] as num?)?.toDouble() ?? 0.12,
      periodMs: (json['period_ms'] as num?)?.toInt() ?? 1571,
      phaseStep: (json['phase_step'] as num?)?.toDouble() ?? 0.65,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'amplitude': amplitude,
      'period_ms': periodMs,
      'phase_step': phaseStep,
    };
  }

  @override
  bool isEqual(AnimationConfigModel other) {
    return other is WaveConfigModel &&
        amplitude == other.amplitude &&
        periodMs == other.periodMs &&
        phaseStep == other.phaseStep;
  }
}
