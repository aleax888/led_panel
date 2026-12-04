import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/theme/palettes/app_colors.dart';
import 'package:led_panel/theme/palettes/app_palette_enum.dart';

class _TestColors extends AppColors {
  const _TestColors({
    super.primary = Colors.blueGrey,
    super.secondary = Colors.blueGrey,
    super.tertiary = Colors.blueGrey,
    super.quaternary = Colors.blueGrey,
    super.quinary = Colors.blueGrey,
  });
}

void main() {
  test('each swatch controls its own family in both modes', () {
    List<Color> roles(ColorScheme s) => [
      s.primaryContainer,
      s.secondaryContainer,
      s.tertiaryContainer,
      s.surface,
      s.outline,
    ];

    const changes = [
      _TestColors(primary: Colors.deepOrange),
      _TestColors(secondary: Colors.deepOrange),
      _TestColors(tertiary: Colors.deepOrange),
      _TestColors(quaternary: Colors.deepOrange),
      _TestColors(quinary: Colors.deepOrange),
    ];
    for (final mode in Brightness.values) {
      final baseline = roles(const _TestColors().forBrightness(mode).scheme);
      for (final (changed, palette) in changes.indexed) {
        final actual = roles(palette.forBrightness(mode).scheme);
        for (final (role, color) in actual.indexed) {
          expect(
            color,
            role == changed ? isNot(baseline[role]) : baseline[role],
            reason: '$mode, changed swatch $changed, role $role',
          );
        }
      }
    }
  });

  for (final palette in AppPaletteEnum.values) {
    for (final mode in Brightness.values) {
      test('${palette.name} $mode keeps text and focus legible', () {
        final variant = palette.colors.forBrightness(mode);
        final s = variant.scheme;
        final status = variant.status;
        for (final (foreground, background) in [
          (s.onPrimaryContainer, s.primaryContainer),
          (s.onSecondaryContainer, s.secondaryContainer),
          (s.onTertiaryContainer, s.tertiaryContainer),
          (s.onSurface, s.surface),
          (s.onSurfaceVariant, s.surfaceContainerLow),
          (s.onSurfaceVariant, variant.inputFill),
          (s.secondary, s.surfaceContainerHigh),
          (s.tertiary, s.surfaceContainerLow),
          (s.onTertiary, s.tertiary),
          (s.onInverseSurface, s.inverseSurface),
          (s.onError, s.error),
          (status.onSuccess, status.success),
          (status.onWarning, status.warning),
          (status.onInfo, status.info),
        ]) {
          expect(
            _contrast(foreground, background),
            greaterThanOrEqualTo(4.5),
            reason: '$foreground on $background',
          );
        }
        expect(
          _contrast(s.outline, variant.inputFill),
          greaterThanOrEqualTo(3),
        );
      });
    }
  }
}

double _contrast(Color a, Color b) {
  final first = a.computeLuminance();
  final second = b.computeLuminance();
  return (math.max(first, second) + 0.05) / (math.min(first, second) + 0.05);
}
