import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/theme/theme_cubit.dart';
import 'package:led_panel/bloc/locale/locale_cubit.dart';
import '../support/widget_app.dart';
import '../support/app_driver.dart';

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
}
