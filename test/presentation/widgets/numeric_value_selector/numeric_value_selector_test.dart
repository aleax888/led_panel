import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/numeric_value_selector.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/step_button.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/custom_slider.dart';
import '../../../support/widget_app.dart';

void main() {
  for (final tapIcon in [false, true]) {
    testWidgets('tapping the ${tapIcon ? "icon" : "label"} shows the help', (
      tester,
    ) async {
      await tester.pumpWidget(
        localizedWidget(
          const NumericValueSelector(
            label: 'Speed',
            values: [0, 10],
            value: 0,
            help: 'Distance traveled each second.',
          ),
        ),
      );
      await tester.tap(
        tapIcon ? find.byIcon(Icons.info_outline) : find.text('SPEED'),
      );
      await tester.pumpAndSettle();
      expect(find.text('Distance traveled each second.'), findsOneWidget);
    });
  }

  testWidgets('seconds accept fractional values between slider stops', (
    tester,
  ) async {
    final changes = <double>[];
    await tester.pumpWidget(
      localizedWidget(
        NumericValueSelector(
          label: 'Time',
          values: const <double>[0, 1, 2],
          value: 1.25,
          onChanged: changes.add,
        ),
      ),
    );
    expect(find.text('1.25'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), '0,08');
    await tester.enterText(find.byType(TextFormField), '0,085');
    expect(find.text('0,085'), findsOneWidget);
    expect(changes.last, 0.085);
    await tester.tap(find.byType(StepButton).last);
    await tester.pump();
    expect(changes.last, 1);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('step buttons stop at the bounds and synchronize the slider', (
    tester,
  ) async {
    final changes = <int>[];
    await tester.pumpWidget(
      localizedWidget(
        NumericValueSelector(
          label: 'Size',
          value: 1,
          values: const [0, 2],
          onChanged: changes.add,
        ),
      ),
    );
    final steps = find.byType(StepButton);
    await tester.tap(steps.last);
    await tester.pump();
    expect(tester.widget<StepButton>(steps.last).onPressed, isNull);
    expect(
      tester.widget<CustomSlider<int>>(find.byType(CustomSlider<int>)).value,
      2,
    );
    await tester.tap(steps.first);
    await tester.pump();
    expect(tester.widget<StepButton>(steps.first).onPressed, isNull);
    expect(changes, [2, 0]);
  });
}
