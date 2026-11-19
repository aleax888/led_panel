import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:led_panel/main.dart' as app;
import '../../test/support/app_driver.dart';

Future<void> startTestApp(WidgetTester tester) async {
  SharedPreferences.setPrefix('led_panel_integration.');
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();
  await prefs.setString('locale', 'en');
  addTearDown(() async {
    await prefs.clear();
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  });
  app.main();
  await pumpUntil(
    tester,
    () =>
        homePage.evaluate().isNotEmpty &&
        find.text('+ NEW').evaluate().isNotEmpty,
  );
}
