import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/l10n/app_localizations.dart';
import 'package:led_panel/data/enums/animation_type_enum.dart';
import 'package:led_panel/data/enums/background_type_enum.dart';
import 'package:led_panel/data/enums/dot_shape_enum.dart';
import 'package:led_panel/data/enums/locale_enum.dart';
import 'package:led_panel/data/enums/crawl_direction_enum.dart';
import 'package:led_panel/data/enums/marquee_direction_enum.dart';
import 'package:led_panel/presentation/widgets/input_label.dart';
import 'package:led_panel/presentation/widgets/option_selector/option_selector.dart';
import 'package:led_panel/presentation/widgets/option_selector/option_selector_factory.dart';
import 'package:led_panel/presentation/widgets/option_selector/option_selector_layout_enum.dart';

void main() {
  for (final layout in OptionSelectorLayoutEnum.values) {
    testWidgets('$layout emits values and reflects parent selection', (
      tester,
    ) async {
      var selectedValue = 1;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                return OptionSelector<int>(
                  options: const [1, 2],
                  selectedValue: selectedValue,
                  layout: layout,
                  onChanged: (value) => setState(() => selectedValue = value),
                  optionBuilder: (_, value, selected, onTap) => SizedBox(
                    width: 100,
                    child: TextButton(
                      onPressed: onTap,
                      child: Text('$value:$selected'),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      );
      expect(find.text('1:true'), findsOneWidget);
      await tester.tap(find.text('2:false'));
      await tester.pump();
      expect(selectedValue, 2);
      expect(find.text('2:true'), findsOneWidget);
      expect(find.text('1:false'), findsOneWidget);
    });

    testWidgets('$layout passes null callbacks when disabled', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: OptionSelector<int>(
              options: const [1, 2],
              selectedValue: 1,
              layout: layout,
              optionBuilder: (_, value, selected, onTap) => SizedBox(
                width: 100,
                child: TextButton(onPressed: onTap, child: Text('$value')),
              ),
            ),
          ),
        ),
      );
      for (final button in tester.widgetList<TextButton>(
        find.byType(TextButton),
      )) {
        expect(button.onPressed, isNull);
      }
      await tester.tap(find.text('2'));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('all factories build with their original options and layouts', (
    tester,
  ) async {
    final factories = <Widget Function(BuildContext)>[
      (context) => OptionSelectorFactory.animation(
        context,
        selectedValue: AnimationTypeEnum.values.first,
      ),
      (context) => OptionSelectorFactory.background(
        context,
        selectedValue: BackgroundTypeEnum.values.first,
      ),
      (context) => OptionSelectorFactory.shape(
        context,
        selectedValue: DotShapeEnum.values.first,
      ),
      (context) =>
          OptionSelectorFactory.fontFamily(context, selectedValue: 'Roboto'),
      (context) => OptionSelectorFactory.locale(
        context,
        selectedValue: LocaleEnum.values.first,
      ),
      (context) => OptionSelectorFactory.crawlDirection(
        context,
        selectedValue: CrawlTextDirectionEnum.values.first,
      ),
      (context) => OptionSelectorFactory.marqueeDirection(
        context,
        selectedValue: MarqueeDirectionEnum.values.first,
      ),
    ];
    for (var index = 0; index < factories.length; index++) {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: Builder(builder: factories[index])),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        find.byType(InputLabel),
        index == 4 ? findsNothing : findsOneWidget,
      );
      expect(
        find.byType(Scrollable),
        index < 5 ? findsOneWidget : findsNothing,
      );
      final inkWells = tester.widgetList<InkWell>(find.byType(InkWell));
      expect(inkWells, isNotEmpty);
      expect(inkWells.every((option) => option.onTap == null), isTrue);
    }
  });
}
