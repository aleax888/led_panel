import 'package:flutter/material.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:led_panel/utils/extensions/localization_extensions.dart';
import 'package:led_panel/theme/constants/app_typography.dart';
import 'package:led_panel/presentation/widgets/option_selector/option_selector.dart';
import 'package:led_panel/presentation/widgets/option_selector/option_selector_layout_enum.dart';
import 'package:led_panel/data/enums/animation_type_enum.dart';
import 'package:led_panel/presentation/widgets/option_selector/animation_selector/animation_option.dart';
import 'package:led_panel/data/enums/background_type_enum.dart';
import 'package:led_panel/presentation/widgets/option_selector/background_selector/background_option.dart';
import 'package:led_panel/data/enums/dot_shape_enum.dart';
import 'package:led_panel/presentation/widgets/option_selector/shape_selector/shape_option.dart';
import 'package:led_panel/presentation/widgets/option_selector/font_family_selector/font_family_option.dart';
import 'package:led_panel/data/enums/locale_enum.dart';
import 'package:led_panel/presentation/widgets/option_selector/locale_selector/locale_option.dart';
import 'package:led_panel/data/enums/crawl_direction_enum.dart';
import 'package:led_panel/presentation/widgets/option_selector/direction_selector/direction_selector_option.dart';
import 'package:led_panel/data/enums/marquee_direction_enum.dart';

/// Typed configurations for the shared option selector.
abstract final class OptionSelectorFactory {
  static const _fontFamilies = [
    AppTypography.fontRoboto,
    AppTypography.fontIntelOneMono,
    AppTypography.fontInter,
    AppTypography.fontIrishGrover,
    AppTypography.fontItalianno,
    AppTypography.fontKarantina,
    AppTypography.fontPixelifySans,
    AppTypography.fontPoppins,
  ];

  static OptionSelector<AnimationTypeEnum> animation(
    BuildContext context, {
    Key? key,
    required AnimationTypeEnum selectedValue,
    ValueChanged<AnimationTypeEnum>? onChanged,
  }) => OptionSelector<AnimationTypeEnum>(
    key: key,
    options: AnimationTypeEnum.values,
    selectedValue: selectedValue,
    onChanged: onChanged,
    label: context.locale.animation,
    help: context.locale.animationHelp,
    optionBuilder: (context, value, selected, onTap) =>
        AnimationOption(animationType: value, selected: selected, onTap: onTap),
  );

  static OptionSelector<BackgroundTypeEnum> background(
    BuildContext context, {
    Key? key,
    required BackgroundTypeEnum selectedValue,
    ValueChanged<BackgroundTypeEnum>? onChanged,
  }) => OptionSelector<BackgroundTypeEnum>(
    key: key,
    options: BackgroundTypeEnum.values,
    selectedValue: selectedValue,
    onChanged: onChanged,
    label: context.locale.background,
    help: context.locale.backgroundHelp,
    optionBuilder: (context, value, selected, onTap) => BackgroundOption(
      backgroundType: value,
      selected: selected,
      onTap: onTap,
    ),
  );

  static OptionSelector<DotShapeEnum> shape(
    BuildContext context, {
    Key? key,
    required DotShapeEnum selectedValue,
    ValueChanged<DotShapeEnum>? onChanged,
  }) => OptionSelector<DotShapeEnum>(
    key: key,
    options: DotShapeEnum.values,
    selectedValue: selectedValue,
    onChanged: onChanged,
    label: context.locale.ledsShape,
    help: context.locale.shapeHelp,
    optionBuilder: (context, value, selected, onTap) =>
        ShapeOption(shape: value, selected: selected, onTap: onTap),
  );

  static OptionSelector<String> fontFamily(
    BuildContext context, {
    Key? key,
    required String selectedValue,
    ValueChanged<String>? onChanged,
  }) => OptionSelector<String>(
    key: key,
    options: _fontFamilies,
    selectedValue: selectedValue,
    onChanged: onChanged,
    label: context.locale.font,
    help: context.locale.fontHelp,
    optionBuilder: (context, value, selected, onTap) =>
        FontFamilyOption(fontFamily: value, selected: selected, onTap: onTap),
  );

  static OptionSelector<LocaleEnum> locale(
    BuildContext context, {
    Key? key,
    required LocaleEnum selectedValue,
    ValueChanged<LocaleEnum>? onChanged,
  }) => OptionSelector<LocaleEnum>(
    key: key,
    options: LocaleEnum.values,
    selectedValue: selectedValue,
    onChanged: onChanged,
    optionBuilder: (context, value, selected, onTap) =>
        LocaleOption(locale: value, selected: selected, onTap: onTap),
  );

  static OptionSelector<CrawlTextDirectionEnum> crawlDirection(
    BuildContext context, {
    Key? key,
    required CrawlTextDirectionEnum selectedValue,
    ValueChanged<CrawlTextDirectionEnum>? onChanged,
  }) => OptionSelector<CrawlTextDirectionEnum>(
    key: key,
    options: CrawlTextDirectionEnum.values,
    selectedValue: selectedValue,
    onChanged: onChanged,
    label: context.locale.direction,
    help: context.locale.directionHelp,
    layout: OptionSelectorLayoutEnum.expanded,
    optionBuilder: (context, value, selected, onTap) => DirectionSelectorOption(
      label: value.localizedLabel(context.locale),
      icon: value.icon,
      selected: selected,
      onTap: onTap,
    ),
  );

  static OptionSelector<MarqueeDirectionEnum> marqueeDirection(
    BuildContext context, {
    Key? key,
    required MarqueeDirectionEnum selectedValue,
    ValueChanged<MarqueeDirectionEnum>? onChanged,
  }) => OptionSelector<MarqueeDirectionEnum>(
    key: key,
    options: MarqueeDirectionEnum.values,
    selectedValue: selectedValue,
    onChanged: onChanged,
    label: context.locale.direction,
    help: context.locale.directionHelp,
    layout: OptionSelectorLayoutEnum.expanded,
    optionBuilder: (context, value, selected, onTap) => DirectionSelectorOption(
      label: value.localizedLabel(context.locale),
      icon: value.icon,
      selected: selected,
      onTap: onTap,
    ),
  );
}
