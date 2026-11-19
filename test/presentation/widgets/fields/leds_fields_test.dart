import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/widgets/led_panel/dot_pattern.dart';
import 'package:led_panel/presentation/pages/config_page.dart';
import 'package:led_panel/data/enums/dot_shape_enum.dart';
import '../../../support/widget_app.dart';
import '../../../support/app_driver.dart';
import '../../../support/panel_fixture.dart';
import 'package:led_panel/presentation/widgets/saved_config_item/saved_config_item.dart';

void main() {
  testWidgets(
    'changing the LED shape updates the preview and saved configuration',
    (tester) async {
      await pumpPanelApp(tester, panels: [samplePanel]);
      await tapControl(tester, find.byIcon(Icons.edit_outlined));
      await tapControl(tester, find.widgetWithText(Tab, 'LEDS'));
      await tapControl(tester, find.byIcon(DotShapeEnum.square.icon));
      final pattern = find.descendant(
        of: find.byType(ConfigPage),
        matching: find.byType(DotPattern),
      );
      expect(
        tester.widget<DotPattern>(pattern).config.shape,
        DotShapeEnum.square,
      );
      await tapControl(tester, find.byType(BackButton));
      await pumpUntil(
        tester,
        () =>
            savedCard.evaluate().length == 1 &&
            tester.widget<SavedConfigItem>(savedCard).config.leds.shape ==
                DotShapeEnum.square,
        reason: 'The saved card did not receive the new LED shape',
      );
      expect(
        tester.widget<SavedConfigItem>(savedCard).config.id,
        samplePanel.id,
      );
    },
  );
}
