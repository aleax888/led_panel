import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/bloc/theme/theme_cubit.dart';
import 'package:led_panel/data/models/led_panel/text_config_model.dart';
import 'package:led_panel/l10n/app_localizations.dart';
import 'package:led_panel/presentation/widgets/option_selector/palette_selector/palette_selection_dialog.dart';
import 'package:led_panel/theme/app_theme.dart';
import 'package:led_panel/theme/palettes/app_palette_enum.dart';
import 'package:led_panel/utils/extensions/localization_extensions.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('selecting a palette updates the controls in light and dark', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final cubit = ThemeCubit();
    addTearDown(cubit.close);
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await tester.pumpWidget(
      BlocProvider.value(
        value: cubit,
        child: BlocBuilder<ThemeCubit, ThemeState>(
          builder: (_, state) => MaterialApp(
            theme: AppTheme.build(state.palette.colors, Brightness.light),
            darkTheme: AppTheme.build(state.palette.colors, Brightness.dark),
            themeMode: state.themeMode,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () => PaletteSelectionDialog.show(context),
                  child: Text(AppLocalizations.of(context)!.colorPalette),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    void expectControls(ColorScheme scheme) {
      final theme = Theme.of(tester.element(find.byType(ElevatedButton)));
      expect(theme.brightness, scheme.brightness);
      expect(
        theme.elevatedButtonTheme.style!.backgroundColor!.resolve({}),
        scheme.primaryContainer,
      );
      expect(
        theme.inputDecorationTheme.focusedBorder!.borderSide.color,
        scheme.outline,
      );
    }

    final prefs = await SharedPreferences.getInstance();
    final locale = AppLocalizations.of(
      tester.element(find.byType(ElevatedButton)),
    )!;
    for (final palette in AppPaletteEnum.values) {
      await tester.tap(find.text('Color palette'));
      await tester.pumpAndSettle();
      final row = find.widgetWithText(ListTile, palette.localizedLabel(locale));
      final swatches = tester.widgetList<ColoredBox>(
        find.descendant(of: row, matching: find.byType(ColoredBox)),
      );
      expect(swatches.map((swatch) => swatch.color), palette.colors.swatches);
      await tester.tap(row);
      await tester.pumpAndSettle();
      for (final brightness in Brightness.values) {
        tester.platformDispatcher.platformBrightnessTestValue = brightness;
        await tester.pumpAndSettle();
        final variant = brightness == Brightness.dark
            ? palette.colors.dark
            : palette.colors.light;
        expectControls(variant.scheme);
      }
      expect(cubit.state.themeMode, ThemeMode.system);
      expect(prefs.getString('theme_palette'), palette.id);
    }
    expect(TextConfigModel.fromJson({}).color, const Color(0xFF45B649));
    expect(const TextConfigModel().color, const Color(0xFF45B649));
  });
}
