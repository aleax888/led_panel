import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/pages/config_page.dart';
import 'package:led_panel/presentation/pages/display_page.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/presentation/widgets/led_panel/animations/wave_animation.dart';
import 'package:led_panel/presentation/widgets/led_panel/backgrounds/linear_gradient_background.dart';
import 'package:led_panel/presentation/widgets/gradient_editor/gradient_editor.dart';
import 'package:led_panel/data/enums/animation_type_enum.dart';
import 'package:led_panel/data/enums/background_type_enum.dart';
import '../../support/widget_app.dart';
import '../../support/app_driver.dart';
import '../../support/panel_fixture.dart';

void main() {
  testWidgets('reopening the editor restores the last docked position', (
    tester,
  ) async {
    await pumpPanelApp(tester);
    await tapControl(tester, find.text('+ NEW'));
    final bubble = find.byIcon(Icons.more_horiz);
    final initial = tester.getCenter(bubble);
    await tester.drag(bubble, const Offset(-300, -160));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    final docked = tester.getCenter(bubble);
    expect(docked.dx, lessThan(initial.dx));
    expect(docked.dy, lessThan(initial.dy));

    await tapControl(tester, find.byType(BackButton));
    expect(savedCard, findsNothing);
    await tapControl(tester, find.text('+ NEW'));
    expect(tester.getCenter(bubble), offsetMoreOrLessEquals(docked, epsilon: 0.5));
  });

  testWidgets(
    'editor bubble docks and shows panel actions inside each corner',
    (tester) async {
      await pumpPanelApp(tester);
      await tapControl(tester, find.text('+ NEW'));
      final bubble = find.byIcon(Icons.more_horiz);
      final fullscreen = find.byTooltip('Open panel in full screen');
      final share = find.byTooltip('Share panel');
      final imageOnly = find.byTooltip('Share image only');
      expect(fullscreen, findsNothing);
      expect(share, findsNothing);
      final initial = tester.getRect(bubble);
      await tester.drag(bubble, const Offset(-260, -100));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final docked = tester.getRect(bubble);
      expect(docked.center.dx, AppSpacing.sm + 28);
      expect(docked.top, lessThan(initial.top));

      await tapControl(tester, find.text('LEDS'));
      expect(tester.getRect(bubble), docked);
      tester.view.viewInsets = const FakeViewPadding(bottom: 280);
      addTearDown(tester.view.resetViewInsets);
      await tester.pump();
      expect(tester.getRect(bubble).bottom, lessThan(docked.bottom));
      final visible = const Rect.fromLTRB(8, 8, 404, 612);
      for (final dx in [-600.0, 600.0]) {
        for (final dy in [-1000.0, 1000.0]) {
          await tester.drag(bubble, Offset(dx, dy));
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 300));
          await tester.tap(bubble);
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 60));
          final center = tester.getCenter(find.byTooltip('Close'));
          double moonDistance() => (tester.getCenter(share) - center).distance;
          final openingDistance = moonDistance();
          await tester.pump(const Duration(milliseconds: 300));
          final openDistance = moonDistance();
          expect(openingDistance, inExclusiveRange(0, openDistance));
          final buttons = [
            share,
            imageOnly,
            fullscreen,
            find.byTooltip('Close'),
          ];
          final rects = buttons.map(tester.getRect).toList();
          for (var i = 0; i < rects.length; i++) {
            expect(rects[i].intersect(visible), rects[i]);
            expect(buttons[i].hitTestable(), findsOneWidget);
            for (final other in rects.skip(i + 1)) {
              expect(rects[i].overlaps(other), isFalse);
            }
          }
          await tester.tap(buttons.last);
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 60));
          expect(moonDistance(), inExclusiveRange(0, openDistance));
          expect(share.hitTestable(), findsNothing);
          await tester.pump(const Duration(milliseconds: 300));
          expect(share, findsNothing);
        }
      }
      await tester.tap(bubble);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(fullscreen);
      await tester.pump();
      await pumpUntil(
        tester,
        () => find.byType(DisplayPage).evaluate().isNotEmpty,
      );
      await pumpUntil(tester, () => bubble.evaluate().isEmpty);
    },
  );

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
