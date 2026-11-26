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

  /// Complete oscillations per second. Zero freezes the wave.
  final double frequencyHz;

  /// The phase step of the wave animation, affecting the speed of the wave's movement.
  final double phaseStep;

  /// Returns the phase step in degrees, which is useful for understanding the wave's movement in a more intuitive unit.
  double get phaseStepDegrees => AngleHandler.radiansToDegrees(phaseStep);

  const WaveConfigModel({
    this.amplitude = 0.12,
    this.frequencyHz = 0.637,
    this.phaseStep = 0.65,
  }) : assert(amplitude >= 0 && amplitude <= 1),
       assert(frequencyHz >= 0);

  @override
  WaveConfigModel copyWith({
    double? amplitude,
    double? frequencyHz,
    double? phaseStep,
  }) {
    return WaveConfigModel(
      amplitude: amplitude ?? this.amplitude,
      frequencyHz: frequencyHz ?? this.frequencyHz,
      phaseStep: phaseStep ?? this.phaseStep,
    );
  }

  factory WaveConfigModel.fromJson(Map<String, dynamic> json) {
    final previousMs = json['period_ms'] as num?;
    return WaveConfigModel(
      amplitude: (json['amplitude'] as num?)?.toDouble() ?? 0.12,
      frequencyHz:
          (json['frequency_hz'] as num?)?.toDouble() ??
          (previousMs == null
              ? 0.637
              : previousMs > 0
              ? 1000 / previousMs
              : 0),
      phaseStep: (json['phase_step'] as num?)?.toDouble() ?? 0.65,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'amplitude': amplitude,
      'frequency_hz': frequencyHz,
      'phase_step': phaseStep,
    };
  }

  @override
  bool isEqual(AnimationConfigModel other) {
    return other is WaveConfigModel &&
        amplitude == other.amplitude &&
        frequencyHz == other.frequencyHz &&
        phaseStep == other.phaseStep;
  }
}
