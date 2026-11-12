import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/widgets/layout/app_fading_scroll.dart';

void main() {
  for (final direction in TextDirection.values) {
    for (final selected in [0, 5, 9]) {
      testWidgets('initial center clamps at edges: $direction / $selected', (
        tester,
      ) async {
        late StateSetter update;
        var selection = selected;
        await tester.pumpWidget(
          Directionality(
            textDirection: direction,
            child: Center(
              child: SizedBox(
                width: 200,
                height: 60,
                child: StatefulBuilder(
                  builder: (context, setState) {
                    update = setState;
                    return AppFadingScroll.items(
                      initialSelectedIndex: selection,
                      spacing: 8,
                      items: List.generate(
                        10,
                        (i) => SizedBox(
                          key: ValueKey(i),
                          width: 40.0 + i * 4,
                          height: 40,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final position = tester
            .state<ScrollableState>(find.byType(Scrollable))
            .position;
        if (selected == 0) {
          expect(position.pixels, position.minScrollExtent);
        } else if (selected == 9) {
          expect(position.pixels, position.maxScrollExtent);
        } else {
          expect(
            tester.getCenter(find.byKey(ValueKey(selected))).dx,
            tester.getCenter(find.byType(AppFadingScroll)).dx,
          );
        }
        position.jumpTo(30);
        await tester.pumpAndSettle();
        update(() => selection = (selected + 1) % 10);
        await tester.pumpAndSettle();
        expect(position.pixels, 30);
        expect(tester.takeException(), isNull);
      });
    }
  }
  testWidgets('content fitting viewport stays at zero', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(
            width: 300,
            height: 60,
            child: AppFadingScroll.items(
              initialSelectedIndex: 1,
              items: [SizedBox(width: 40), SizedBox(width: 60)],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final position = tester
        .state<ScrollableState>(find.byType(Scrollable))
        .position;
    expect(position.pixels, 0);
    expect(position.maxScrollExtent, 0);
    expect(tester.takeException(), isNull);
  });
}
