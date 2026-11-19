import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/widgets/saved_config_item/favorite_button.dart';
import 'package:led_panel/presentation/widgets/saved_config_item/saved_config_item.dart';
import '../../../support/widget_app.dart';
import '../../../support/app_driver.dart';
import '../../../support/panel_fixture.dart';

void main() {
  testWidgets('cancel deletion keeps a card that can then be favorited', (
    tester,
  ) async {
    await pumpPanelApp(tester, panels: [samplePanel]);
    await tapControl(tester, find.byIcon(Icons.delete_outline));
    await tapControl(tester, find.text('Cancel'));
    expect(tester.widget<SavedConfigItem>(savedCard).config.id, samplePanel.id);
    await tapControl(tester, find.byType(FavoriteButton));
    await tapControl(tester, find.text('FAVORITES'));
    expect(tester.widget<SavedConfigItem>(savedCard).config.favorite, isTrue);
  });
}
