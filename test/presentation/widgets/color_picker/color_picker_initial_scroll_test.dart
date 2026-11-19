import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/l10n/app_localizations.dart';
import 'package:led_panel/presentation/widgets/color_picker/color_option.dart';
import 'package:led_panel/presentation/widgets/color_picker/color_picker_field.dart';
import 'package:led_panel/presentation/widgets/layout/app_fading_scroll.dart';

void main() {
  for (final color in [Colors.green, Colors.blue, Colors.purple]) {
    testWidgets('centers restored color ${color.toARGB32()}', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 360,
                child: ColorPickerField(
                  color: Color(color.toARGB32()),
                  onChanged: (_) {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final selected = find.byWidgetPredicate(
        (widget) =>
            widget is ColorOption &&
            widget.color.toARGB32() == color.toARGB32(),
      );
      expect(
        tester.getCenter(selected).dx,
        closeTo(tester.getCenter(find.byType(AppFadingScroll)).dx, 0.01),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
