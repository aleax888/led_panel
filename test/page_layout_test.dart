import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/widgets/layout/app_page_body.dart';
import 'package:led_panel/presentation/widgets/multi_tabs/multi_tabs_view.dart';
import 'package:led_panel/presentation/widgets/multi_tabs/separated_list_tab.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';

void main() {
  testWidgets(
    'tabs retain content insets at scroll boundaries and after switching',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppPageBody(
              child: MultiTabsView(
                tabNames: const ['First', 'Second'],
                tabViews: [
                  SeparatedListTab(
                    children: List.generate(
                      12,
                      (i) => SizedBox(key: ValueKey('field-$i'), height: 100),
                    ),
                  ),
                  const SeparatedListTab(
                    children: [
                      SizedBox(key: ValueKey('second-field'), height: 100),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      final firstList = find.byType(ListView).first;
      final viewport = tester.getRect(firstList);
      final first = tester.getRect(find.byKey(const ValueKey('field-0')));
      expect(first.left, AppSpacing.md);
      expect(first.right, viewport.right - AppSpacing.md);
      expect(first.top, viewport.top + AppSpacing.md);
      final scrollable = find
          .descendant(of: firstList, matching: find.byType(Scrollable))
          .first;
      final position = tester.state<ScrollableState>(scrollable).position;
      position.jumpTo(position.maxScrollExtent);
      await tester.pumpAndSettle();
      expect(
        tester.getRect(find.byKey(const ValueKey('field-11'))).bottom,
        viewport.bottom - AppSpacing.lg,
      );
      await tester.tap(find.text('SECOND'));
      await tester.pumpAndSettle();
      final second = tester.getRect(find.byKey(const ValueKey('second-field')));
      expect(second.left, AppSpacing.md);
      expect(second.top, viewport.top + AppSpacing.md);
      expect(tester.takeException(), isNull);
    },
  );
}
