import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/numeric_value_selector.dart';
import 'package:led_panel/presentation/widgets/numeric_value_selector/step_button.dart';
import '../../../support/widget_app.dart';

void main() {
  testWidgets('step buttons stop at the bounds and synchronize the slider', (
    tester,
  ) async {
    final changes = <int>[];
    await tester.pumpWidget(
      localizedWidget(
        NumericValueSelector(
          label: 'Size',
          value: 1,
          minValue: 0,
          maxValue: 2,
          incrementStep: 3,
          decrementStep: 3,
          onChanged: changes.add,
        ),
      ),
    );
    final steps = find.byType(StepButton);
    await tester.tap(steps.last);
    await tester.pump();
    expect(tester.widget<StepButton>(steps.last).onPressed, isNull);
    expect(tester.widget<Slider>(find.byType(Slider)).value, 2);
    await tester.tap(steps.first);
    await tester.pump();
    expect(tester.widget<StepButton>(steps.first).onPressed, isNull);
    expect(changes, [2, 0]);
  });
}
