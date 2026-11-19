import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/widgets/no_content_feedback.dart';
import '../../support/widget_app.dart';
import '../../support/app_driver.dart';
import '../../support/panel_fixture.dart';

void main() {
  testWidgets('empty recents and favorites show feedback', (tester) async {
    await pumpPanelApp(tester);
    expect(find.byType(NoContentFeedback), findsOneWidget);
    await tapControl(tester, find.text('FAVORITES'));
    expect(find.byType(NoContentFeedback), findsOneWidget);
  });
  testWidgets('favorites appear in their own tab', (tester) async {
    await pumpPanelApp(tester, panels: [samplePanel.copyWith(favorite: true)]);
    expect(savedCard, findsNothing);
    await tapControl(tester, find.text('FAVORITES'));
    expect(savedCard, findsOneWidget);
  });
}
