import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/data/enums/background_type_enum.dart';
import 'package:led_panel/presentation/widgets/gradient_editor/radial_gradient_editor.dart';
import 'package:led_panel/presentation/widgets/led_panel/led_panel.dart';
import 'package:led_panel/presentation/widgets/saved_config_item/saved_config_item.dart';

import '../../support/app_driver.dart';
import '../../support/panel_fixture.dart';
import '../../support/widget_app.dart';

void main() {
  testWidgets(
    'edits a radial background in the preview and restores it on reopen',
    (tester) async {
      await pumpPanelApp(tester, panels: [samplePanel]);
      await tapControl(tester, find.byIcon(Icons.edit_outlined));
      await tapControl(tester, find.text('BG'));
      await tapControl(
        tester,
        find.byIcon(BackgroundTypeEnum.radialGradient.icon),
      );

      final editor = find.byType(RadialGradientEditor);
      RadialGradient panelGradient() {
        final decoration = find.descendant(
          of: find.byType(LedPanel),
          matching: find.byWidgetPredicate(
            (w) =>
                w is DecoratedBox &&
                w.decoration is BoxDecoration &&
                (w.decoration as BoxDecoration).gradient is RadialGradient,
          ),
        );
        final box = tester.widget<DecoratedBox>(decoration);
        return (box.decoration as BoxDecoration).gradient! as RadialGradient;
      }

      final marker = find.byIcon(Icons.my_location);
      await tester.ensureVisible(marker);
      await tester.pump();
      final origin = tester.getCenter(marker);
      await tester.dragFrom(origin, const Offset(50, -24));
      await pumpUntil(tester, () => panelGradient().center != Alignment.center);
      final center = panelGradient().center as Alignment;
      expect(center.x, greaterThan(0));
      expect(center.y, lessThan(0));

      final radiusField = find.descendant(
        of: editor,
        matching: find.byType(TextFormField),
      );
      await tester.ensureVisible(radiusField);
      await tester.enterText(radiusField, '85');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(panelGradient().radius, 0.85);
      await tapControl(tester, find.byTooltip('Add stop'));
      await tapControl(tester, find.text('Add'));
      final edited = panelGradient();
      expect(edited.stops, [0, 0.5, 1]);
      expect(edited.colors, hasLength(3));

      await tapControl(
        tester,
        find.byIcon(BackgroundTypeEnum.linearGradient.icon),
      );
      expect(editor, findsNothing);
      await tapControl(
        tester,
        find.byIcon(BackgroundTypeEnum.radialGradient.icon),
      );
      expect(panelGradient(), edited);
      await tapControl(tester, find.byType(BackButton));
      await pumpUntil(
        tester,
        () =>
            savedCard.evaluate().isNotEmpty &&
            tester.widget<SavedConfigItem>(savedCard).config.background.type ==
                BackgroundTypeEnum.radialGradient,
        reason: 'The saved card should show the edited radial gradient',
      );
      await tapControl(tester, find.byIcon(Icons.edit_outlined));
      await tapControl(tester, find.text('BG'));
      await pumpUntil(tester, () => editor.evaluate().isNotEmpty);
      expect(panelGradient(), edited);
    },
  );
}
