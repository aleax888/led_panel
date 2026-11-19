import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/pages/home_page.dart';
import 'package:led_panel/presentation/widgets/saved_config_item/saved_config_item.dart';

Future<void> pumpUntil(
  WidgetTester tester,
  bool Function() ready, {
  String? reason,
}) async {
  for (var i = 0; i < 100; i++) {
    await tester.pump(const Duration(milliseconds: 50));
    if (ready()) return;
  }
  fail(reason ?? 'The expected UI state did not appear');
}

Future<void> tapControl(WidgetTester tester, Finder finder) async {
  await pumpUntil(
    tester,
    () => finder.evaluate().isNotEmpty,
    reason: 'Missing $finder',
  );
  await tester.ensureVisible(finder.first);
  await tester.pump();
  await tester.tap(finder.first);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump();
}

Finder get savedCard => find.byType(SavedConfigItem);
Finder get homePage => find.byType(HomePage);
