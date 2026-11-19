import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:led_panel/presentation/widgets/saved_config_item/saved_config_item.dart';
import 'package:led_panel/presentation/widgets/saved_config_item/favorite_button.dart';
import 'package:led_panel/data/enums/animation_type_enum.dart';
import 'package:led_panel/data/enums/background_type_enum.dart';
import '../test/support/app_driver.dart';
import './support/start_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('create, reopen, edit, favorite and delete a panel', (
    tester,
  ) async {
    await startTestApp(tester);
    tester.testTextInput.register();
    addTearDown(tester.testTextInput.unregister);
    await tapControl(tester, find.text('+ NEW'));
    await tester.enterText(find.byType(TextFormField).first, 'Platform 4');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tapControl(tester, find.text('ANIM'));
    await tapControl(tester, find.byIcon(AnimationTypeEnum.wave.icon));
    await tapControl(tester, find.text('BG'));
    await tapControl(
      tester,
      find.byIcon(BackgroundTypeEnum.linearGradient.icon),
    );
    await tapControl(tester, find.byType(BackButton));
    await pumpUntil(tester, () => savedCard.evaluate().length == 1);
    final saved = tester.widget<SavedConfigItem>(savedCard).config;
    expect(saved.text.message, 'Platform 4');
    expect(saved.animation.type, AnimationTypeEnum.wave);
    expect(saved.background.type, BackgroundTypeEnum.linearGradient);
    await tapControl(tester, find.byIcon(Icons.edit_outlined));
    final editor = find.byType(TextFormField).first;
    expect(tester.widget<TextFormField>(editor).initialValue, 'Platform 4');
    await tester.enterText(editor, 'Platform 5');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tapControl(tester, find.byType(BackButton));
    await pumpUntil(
      tester,
      () =>
          savedCard.evaluate().length == 1 &&
          tester.widget<SavedConfigItem>(savedCard).config.text.message ==
              'Platform 5',
    );
    expect(tester.widget<SavedConfigItem>(savedCard).config.id, saved.id);
    await tapControl(tester, find.byType(FavoriteButton));
    await tapControl(tester, find.text('FAVORITES'));
    await pumpUntil(
      tester,
      () =>
          savedCard.evaluate().length == 1 &&
          tester.widget<SavedConfigItem>(savedCard).config.favorite,
    );
    await tapControl(tester, find.byIcon(Icons.delete_outline));
    await tapControl(tester, find.text('Delete'));
    await pumpUntil(tester, () => savedCard.evaluate().isEmpty);
    await tapControl(tester, find.text('RECENTS'));
    expect(savedCard, findsNothing);
  });
}
