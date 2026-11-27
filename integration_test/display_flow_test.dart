import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:led_panel/data/enums/animation_type_enum.dart';
import 'package:led_panel/presentation/pages/display_page.dart';
import 'package:led_panel/presentation/widgets/lock_display_button.dart';
import 'package:led_panel/presentation/widgets/led_panel/led_panel.dart';
import '../test/support/app_driver.dart';
import './support/start_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'display rotates, stays open while locked and returns to portrait',
    (tester) async {
      await startTestApp(tester);
      // Save through the editor so the home list and its preview are updated.
      await tapControl(tester, find.text('+ NEW'));
      await tapControl(tester, find.text('ANIM'));
      await tapControl(tester, find.byIcon(AnimationTypeEnum.none.icon));
      await tapControl(tester, find.byType(BackButton));
      await tapControl(
        tester,
        find.descendant(of: savedCard, matching: find.byType(LedPanel)),
      );
      final lock = find.byType(LockDisplayButton);
      bool landscape() =>
          tester.view.physicalSize.width > tester.view.physicalSize.height;
      await pumpUntil(tester, () => landscape() && lock.evaluate().isNotEmpty);
      await tapControl(tester, lock);
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(tester.widget<LockDisplayButton>(lock).isLocked, isTrue);
      expect(find.byType(DisplayPage), findsOneWidget);
      await tapControl(tester, lock);
      await tester.binding.handlePopRoute();
      await pumpUntil(
        tester,
        () => !landscape() && savedCard.evaluate().length == 1,
      );
    },
  );
}
