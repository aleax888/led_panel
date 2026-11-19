import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/utils/widget_capture_handler.dart';

void main() {
  testWidgets('captures a painted panel as PNG and handles a missing panel', (
    tester,
  ) async {
    final key = GlobalKey();
    expect(await WidgetCaptureHandler.toXFile(key), isNull);
    await tester.pumpWidget(
      Center(
        child: RepaintBoundary(
          key: key,
          child: const SizedBox(
            width: 16,
            height: 12,
            child: ColoredBox(color: Colors.green),
          ),
        ),
      ),
    );
    final bytes = await tester.runAsync(
      () => WidgetCaptureHandler.toPngBytes(key, pixelRatio: 1),
    );
    expect(bytes!.take(8), [137, 80, 78, 71, 13, 10, 26, 10]);
  });
}
