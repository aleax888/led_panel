import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:material_color_utilities/material_color_utilities.dart'
    show Hct, TonalPalette;

import 'app_status_colors.dart';

/// Cinco colores base por paleta. Los widgets leen los roles de [ColorScheme]
/// del tema activo para recibir el tono y el color de texto de cada superficie.
@immutable
abstract class AppColors {
  const AppColors({
    required this.primary,
    required this.secondary,
    required this.tertiary,
    required this.quaternary,
    required this.quinary,
  });

  /// Acción principal de la pantalla, confirmaciones y botón flotante.
  final Color primary;

  /// Navegación, encabezados y acciones auxiliares, como importar o cancelar.
  final Color secondary;

  /// Selección y valores activos en pestañas, opciones, favoritos e interruptores.
  final Color tertiary;

  /// Superficies y texto de páginas, tarjetas, campos y diálogos.
  final Color quaternary;

  /// Contornos, divisores y el indicador de foco de los campos.
  final Color quinary;

  List<Color> get swatches => [
    primary,
    secondary,
    tertiary,
    quaternary,
    quinary,
  ];

  // Una variante por paleta y brillo, también al reconstruir por cambio de idioma.
  static final _light = Expando<AppColorVariant>();
  static final _dark = Expando<AppColorVariant>();

  AppColorVariant get light =>
      _light[this] ??= AppColorVariant._from(this, Brightness.light);
  AppColorVariant get dark =>
      _dark[this] ??= AppColorVariant._from(this, Brightness.dark);

  AppColorVariant forBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;
}

@immutable
class AppColorVariant {
  const AppColorVariant._(this.scheme, this.status);

  final ColorScheme scheme;
  final AppStatusColors status;

  Color get scaffoldBackground => scheme.surface;
  Color get inputFill => scheme.surfaceContainerHigh;
  Color get disabledBackground => scheme.surfaceContainerHighest;
  Color get disabledForeground => scheme.onSurfaceVariant;
  Color get textAction => scheme.secondary;

  factory AppColorVariant._from(AppColors palette, Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final action = _tones(palette.primary);
    final navigation = _tones(palette.secondary);
    final selection = _tones(palette.tertiary);
    final edge = _tones(palette.quinary);
    final base = Hct.fromInt(palette.quaternary.toARGB32());
    // Limita la saturación en superficies extensas, conservando el matiz.
    final surface = TonalPalette.of(base.hue, math.min(base.chroma, 18.0));
    Color tone(TonalPalette scale, int lightTone, int darkTone) =>
        Color(scale.get(dark ? darkTone : lightTone));

    final actionFill = action.within(dark ? 48 : 12, 93);
    final navigationFill = navigation.within(dark ? 18 : 24, dark ? 42 : 90);
    final selectedFill = selection.within(dark ? 34 : 55, dark ? 80 : 93);

    final scheme = ColorScheme(
      brightness: brightness,
      primary: tone(action, 35, 82),
      onPrimary: tone(action, 100, 12),
      primaryContainer: actionFill,
      onPrimaryContainer: _foregroundOn(actionFill),
      primaryFixed: Color(action.get(90)),
      primaryFixedDim: Color(action.get(80)),
      onPrimaryFixed: Color(action.get(10)),
      onPrimaryFixedVariant: Color(action.get(30)),
      secondary: tone(navigation, 35, 82),
      onSecondary: tone(navigation, 100, 12),
      secondaryContainer: navigationFill,
      onSecondaryContainer: _foregroundOn(navigationFill),
      secondaryFixed: Color(navigation.get(90)),
      secondaryFixedDim: Color(navigation.get(80)),
      onSecondaryFixed: Color(navigation.get(10)),
      onSecondaryFixedVariant: Color(navigation.get(30)),
      tertiary: tone(selection, 35, 82),
      onTertiary: tone(selection, 100, 12),
      tertiaryContainer: selectedFill,
      onTertiaryContainer: _foregroundOn(selectedFill),
      tertiaryFixed: Color(selection.get(90)),
      tertiaryFixedDim: Color(selection.get(80)),
      onTertiaryFixed: Color(selection.get(10)),
      onTertiaryFixedVariant: Color(selection.get(30)),
      surface: tone(surface, 95, 9),
      onSurface: tone(surface, 12, 95),
      onSurfaceVariant: tone(surface, 34, 80),
      surfaceDim: tone(surface, 86, 6),
      surfaceBright: tone(surface, 99, 28),
      surfaceContainerLowest: tone(surface, 100, 5),
      surfaceContainerLow: tone(surface, 98, 14),
      surfaceContainer: tone(surface, 94, 18),
      surfaceContainerHigh: tone(surface, 91, 22),
      surfaceContainerHighest: tone(surface, 88, 26),
      outline: tone(edge, 43, 70),
      outlineVariant: tone(edge, 76, 38),
      inverseSurface: tone(surface, 20, 90),
      onInverseSurface: tone(surface, 95, 15),
      inversePrimary: tone(action, 82, 35),
      surfaceTint: tone(surface, 40, 80),
      shadow: Colors.black,
      scrim: Colors.black,
      error: tone(_error, 40, 80),
      onError: tone(_error, 100, 20),
      errorContainer: tone(_error, 90, 30),
      onErrorContainer: tone(_error, 10, 90),
    );
    return AppColorVariant._(
      scheme,
      AppStatusColors(
        success: tone(_success, 35, 82),
        onSuccess: tone(_success, 100, 12),
        warning: tone(_warning, 35, 82),
        onWarning: tone(_warning, 100, 12),
        info: scheme.secondaryContainer,
        onInfo: scheme.onSecondaryContainer,
      ),
    );
  }

  // Los avisos mantienen el significado de éxito, advertencia y error.
  static final _success = _tones(const Color(0xFF2E8A52));
  static final _warning = _tones(const Color(0xFFE0A83E));
  static final _error = _tones(const Color(0xFFBA1A1A));

  static TonalPalette _tones(Color seed) =>
      TonalPalette.fromHct(Hct.fromInt(seed.toARGB32()));

  static Color _foregroundOn(Color background) {
    final luminance = background.computeLuminance() + 0.05;
    final whiteContrast = 1.05 / luminance;
    final blackContrast = luminance / 0.05;
    return whiteContrast > blackContrast ? Colors.white : Colors.black;
  }
}

extension on TonalPalette {
  /// Conserva el color original cuando su luminosidad cabe en la variante.
  Color within(int minimum, int maximum) {
    if (keyColor.tone < minimum) return Color(get(minimum));
    if (keyColor.tone > maximum) return Color(get(maximum));
    return Color(keyColor.toInt());
  }
}
