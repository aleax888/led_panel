part of 'led_panel_bloc.dart';

@immutable
final class LedPanelState {
  final LedPanelConfigModel config;
  final LedPanelConfigModel initialConfig;

  const LedPanelState({
    this.config = const LedPanelConfigModel(),
    LedPanelConfigModel? initialConfig,
  }) : initialConfig = initialConfig ?? config;

  LedPanelState copyWith({LedPanelConfigModel? config}) {
    return LedPanelState(
      config: config ?? this.config,
      initialConfig: initialConfig,
    );
  }
}
