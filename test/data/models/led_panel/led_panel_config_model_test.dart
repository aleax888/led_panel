import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/data/models/led_panel/led_panel_config_model.dart';
import '../../../support/panel_fixture.dart';

void main() {
  test(
    'serialized panel retains its metadata, text, animation, background and LEDs',
    () {
      final saved = samplePanel.copyWith(favorite: true);
      final restored = LedPanelConfigModel.fromJson(
        jsonDecode(jsonEncode(saved.toJson())),
      );
      expect(restored.toJson(), saved.toJson());
      expect(restored.text.message, 'Station 12');
      expect(restored.createdAt, DateTime.utc(2024, 5, 12));
      expect(restored.leds.size, 0.09);
      expect(restored.favorite, isTrue);
      expect(samplePanel.favorite, isFalse);
    },
  );
  test(
    'unknown effect names fall back while retaining the rest of the panel',
    () {
      final json = samplePanel.toJson()
        ..['animation'] = {'type': 'future'}
        ..['background'] = {'type': 'future'};
      final restored = LedPanelConfigModel.fromJson(json);
      expect(restored.animation.type.name, 'marquee');
      expect(restored.background.type.name, 'solidColor');
      expect(restored.text.toJson(), samplePanel.text.toJson());
    },
  );
}
