import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/pages/config_page.dart';
import 'package:led_panel/presentation/widgets/led_panel/animations/wave_animation.dart';
import 'package:led_panel/presentation/widgets/led_panel/backgrounds/linear_gradient_background.dart';
import 'package:led_panel/presentation/widgets/gradient_editor/gradient_editor.dart';
import 'package:led_panel/data/enums/animation_type_enum.dart';
import 'package:led_panel/data/enums/background_type_enum.dart';
import '../../support/widget_app.dart';
import '../../support/app_driver.dart';
import '../../support/panel_fixture.dart';

void main() {
  testWidgets(
    'reopened editor restores values and switches preview and controls',
    (tester) async {
      await pumpPanelApp(tester, panels: [samplePanel]);
      await tapControl(tester, find.byIcon(Icons.edit_outlined));
      expect(
        tester
            .widget<TextFormField>(find.byType(TextFormField).first)
            .initialValue,
        'Station 12',
      );
      Finder previewPart(Type type) => find.descendant(
        of: find.byType(ConfigPage),
        matching: find.byType(type),
      );
      expect(previewPart(WaveAnimation), findsOneWidget);
      expect(previewPart(LinearGradientBackground), findsOneWidget);
      await tapControl(tester, find.text('ANIM'));
      expect(find.text('AMPLITUDE'), findsOneWidget);
      await tapControl(tester, find.byIcon(AnimationTypeEnum.none.icon));
      expect(previewPart(WaveAnimation), findsNothing);
      expect(find.text('AMPLITUDE'), findsNothing);
      await tapControl(tester, find.text('BG'));
      expect(find.byType(GradientEditor), findsOneWidget);
      await tapControl(tester, find.byIcon(BackgroundTypeEnum.solidColor.icon));
      expect(find.byType(GradientEditor), findsNothing);
      expect(previewPart(LinearGradientBackground), findsNothing);
      await tapControl(tester, find.byType(BackButton));
      await pumpUntil(tester, () => savedCard.evaluate().isNotEmpty);
    },
  );
}
