import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:led_panel/main.dart';
import 'package:led_panel/data/models/led_panel/led_panel_config_model.dart';
import 'package:led_panel/l10n/app_localizations.dart';
import './app_driver.dart';

Future<void> pumpPanelApp(
  WidgetTester tester, {
  List<LedPanelConfigModel> panels = const [],
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(412, 900);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  SharedPreferences.setMockInitialValues({
    'locale': 'en',
    'theme_mode': 'light',
    'led_panel_list_v2': jsonEncode(panels.map((p) => p.toJson()).toList()),
  });
  await initializeDateFormatting();
  await tester.pumpWidget(const LedPanelApp());
  await pumpUntil(tester, () => find.text('+ NEW').evaluate().isNotEmpty);
}

Widget localizedWidget(Widget child) => MaterialApp(
  locale: const Locale('en'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);
