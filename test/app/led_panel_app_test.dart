import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/theme/theme_cubit.dart';
import 'package:led_panel/bloc/locale/locale_cubit.dart';
import 'package:led_panel/presentation/widgets/led_panel/led_panel.dart';
import 'package:led_panel/theme/palettes/app_palette_enum.dart';
import '../support/widget_app.dart';
import '../support/app_driver.dart';
import '../support/panel_fixture.dart';

void main() {
  testWidgets('home responds to theme and language changes', (tester) async {
    await pumpPanelApp(tester);
    expect(homePage, findsOneWidget);
    final context = tester.element(homePage);
    expect(Theme.of(context).brightness, Brightness.light);
    await context.read<ThemeCubit>().switchThemeMode();
    await context.read<LocaleCubit>().changeLocaleMode(.es);
    await tester.pumpAndSettle();
    expect(Theme.of(context).brightness, Brightness.dark);
    expect(Localizations.localeOf(context).languageCode, 'es');
    expect(find.text('+ NEW'), findsNothing);
  });

  testWidgets(
    'home and editor use palette roles around the saved LED artwork',
    (tester) async {
      await pumpPanelApp(tester, panels: [samplePanel]);
      await pumpUntil(tester, () => savedCard.evaluate().isNotEmpty);
      final cubit = tester.element(homePage).read<ThemeCubit>();
      const palette = AppPaletteEnum.aleax;
      await cubit.selectPalette(palette);
      await tester.pump();
      await tester.pump(kThemeAnimationDuration);

      Color? ink(Finder text) =>
          tester.renderObject<RenderParagraph>(text).text.style?.color;
      final light = palette.colors.light.scheme;
      expect(ink(find.text('+ NEW')), light.onPrimaryContainer);
      expect(ink(find.text('HOME')), light.onSecondaryContainer);
      expect(ink(find.text('RECENTS')), light.onTertiaryContainer);

      await tapControl(tester, find.byIcon(Icons.edit_outlined));
      await cubit.setThemeMode(ThemeMode.dark);
      await tester.pump();
      await tester.pump(kThemeAnimationDuration);
      final dark = palette.colors.dark.scheme;
      expect(ink(find.text('CUSTOMIZATION')), dark.onSecondaryContainer);
      expect(
        ink(
          find.descendant(of: find.byType(TabBar), matching: find.text('TEXT')),
        ),
        dark.onTertiaryContainer,
      );
      final preview = tester.widget<LedPanel>(find.byType(LedPanel)).config;
      expect(preview.text.color.toARGB32(), samplePanel.text.color.toARGB32());
      expect(preview.background.toJson(), samplePanel.background.toJson());
    },
  );
}
