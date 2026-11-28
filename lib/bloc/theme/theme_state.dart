part of 'theme_cubit.dart';

@immutable
final class ThemeState {
  final ThemeMode themeMode;

  final AppPaletteEnum palette;

  const ThemeState({
    this.themeMode = ThemeMode.system,
    this.palette = AppPaletteEnum.classic,
  });

  ThemeState copyWith({ThemeMode? themeMode, AppPaletteEnum? palette}) =>
      ThemeState(
        themeMode: themeMode ?? this.themeMode,
        palette: palette ?? this.palette,
      );
}
