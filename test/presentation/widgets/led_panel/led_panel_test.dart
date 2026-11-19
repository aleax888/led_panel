import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/widgets/led_panel/led_panel.dart';
import 'package:led_panel/presentation/widgets/led_panel/animations/wave_animation.dart';
import 'package:led_panel/presentation/widgets/led_panel/dot_pattern.dart';
import '../../../support/panel_fixture.dart';

void main() {
  testWidgets('wave advances while the LED pattern retains the chosen size', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: LedPanel(
            config: samplePanel,
            panelWidth: 300,
            panelHeight: 120,
          ),
        ),
      ),
    );
    final firstLetter = find
        .descendant(
          of: find.byType(WaveAnimation),
          matching: find.byType(Transform),
        )
        .first;
    final yBefore = tester.widget<Transform>(firstLetter).transform.storage[13];
    await tester.pump(const Duration(milliseconds: 250));
    expect(
      tester.widget<Transform>(firstLetter).transform.storage[13],
      isNot(yBefore),
    );
    expect(tester.widget<DotPattern>(find.byType(DotPattern)).config.size, 9);
  });
}
