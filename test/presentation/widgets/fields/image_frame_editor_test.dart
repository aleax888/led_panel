import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/data/models/led_panel/background_configs/image_config_model.dart';
import 'package:led_panel/presentation/widgets/fields/background_fields/image_frame_editor.dart';
import 'package:led_panel/presentation/widgets/led_panel/backgrounds/image_background.dart';

import '../../../support/widget_app.dart';

void main() {
  testWidgets('reframes an image and applies zoom and opacity', (tester) async {
    var config = ImageConfigModel.fromJson({
      'url': 'assets/images/led_shapes/star.png',
    });
    expect(config.alignment, Alignment.center);
    expect(config.zoom, 1);
    expect(config.opacity, 1);
    await tester.pumpWidget(
      localizedWidget(
        Center(
          child: SizedBox(
            width: 200,
            child: StatefulBuilder(
              builder: (context, setState) => ImageFrameEditor(
                config: config,
                onAlignmentChanged: (value) =>
                    setState(() => config = config.copyWith(alignment: value)),
                onZoomChanged: (value) =>
                    setState(() => config = config.copyWith(zoom: value)),
                onOpacityChanged: (value) =>
                    setState(() => config = config.copyWith(opacity: value)),
              ),
            ),
          ),
        ),
      ),
    );
    final frame = find.byType(ImageBackground);
    final rect = tester.getRect(frame);
    await tester.tapAt(
      rect.topLeft + Offset(rect.width * 0.25, rect.height * 0.75),
    );
    await tester.pump();
    expect(config.alignment.x, closeTo(-0.5, 0.001));
    expect(config.alignment.y, closeTo(0.5, 0.001));
    await tester.enterText(find.byType(TextFormField).first, '200');
    await tester.pump();
    await tester.enterText(find.byType(TextFormField).last, '30');
    await tester.pump();
    expect(tester.widget<ImageBackground>(frame).config.zoom, 2);
    expect(
      tester
          .widget<Opacity>(
            find.descendant(of: frame, matching: find.byType(Opacity)).first,
          )
          .opacity,
      0.3,
    );
  });
}
