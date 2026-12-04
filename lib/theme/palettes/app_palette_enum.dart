import 'app_colors.dart';
import 'aleax_colors.dart';
import 'michi_colors.dart';
import 'classic_colors.dart';
import 'neon_colors.dart';
import 'ocean_colors.dart';
import 'samurai_colors.dart';

enum AppPaletteEnum {
  classic('classic', ClassicColors()),
  ocean('ocean', OceanColors()),
  neon('neon', NeonColors()),
  samurai('samurai', SamuraiColors()),
  aleax('aleax', AleaxColors()),
  michi('michi', MichiColors());

  const AppPaletteEnum(this.id, this.colors);

  final String id;
  final AppColors colors;

  static AppPaletteEnum fromId(String? id) =>
      values.firstWhere((palette) => palette.id == id, orElse: () => classic);
}
