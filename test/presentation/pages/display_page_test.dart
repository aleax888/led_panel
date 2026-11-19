import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/widgets/led_panel/led_panel.dart';
import 'package:led_panel/presentation/widgets/lock_display_button.dart';
import 'package:led_panel/presentation/pages/display_page.dart';
import '../../support/widget_app.dart';
import '../../support/app_driver.dart';
import '../../support/panel_fixture.dart';

void main() {
  testWidgets('display ignores back when locked and exits after unlocking', (
    tester,
  ) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async => null,
    );
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await pumpPanelApp(tester, panels: [samplePanel]);
    await tapControl(tester, find.byType(LedPanel));
    final lock = find.byType(LockDisplayButton);
    await tapControl(tester, lock);
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(tester.widget<LockDisplayButton>(lock).isLocked, isTrue);
    await tapControl(tester, lock);
    await tester.binding.handlePopRoute();
    await pumpUntil(tester, () => find.byType(DisplayPage).evaluate().isEmpty);
    expect(homePage, findsOneWidget);
  });
}
