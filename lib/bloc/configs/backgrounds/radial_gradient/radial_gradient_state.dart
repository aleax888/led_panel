part of 'radial_gradient_cubit.dart';

@immutable
final class RadialGradientState {
  final RadialGradientConfigModel config;
  const RadialGradientState({RadialGradientConfigModel? config})
    : config = config ?? const RadialGradientConfigModel();

  RadialGradientState copyWith({RadialGradientConfigModel? config}) {
    return RadialGradientState(config: config ?? this.config);
  }
}
