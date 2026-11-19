import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/widgets/gradient_editor/gradient_editor.dart';
import 'package:led_panel/presentation/widgets/gradient_editor/gradient_stop.dart';
import '../../../support/widget_app.dart';

void main() {
  testWidgets('inserts an interpolated stop at the entered percentage', (
    tester,
  ) async {
    List<GradientStop>? result;
    await tester.pumpWidget(
      localizedWidget(
        GradientEditor(
          stops: const [
            GradientStop(position: 0, color: Colors.black),
            GradientStop(position: 100, color: Colors.white),
          ],
          onChanged: (stops) => result = stops,
        ),
      ),
    );
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '25');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(result!.map((s) => s.position), [0, 25, 100]);
    expect(result![1].color, Color.lerp(Colors.black, Colors.white, 0.25));
    expect(find.text('25%'), findsOneWidget);
  });
}
