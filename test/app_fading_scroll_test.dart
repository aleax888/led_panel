import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/presentation/widgets/layout/app_fading_scroll.dart';

void main() {
  for (final direction in TextDirection.values) {
    testWidgets('fades overflow and responds to resize ($direction)', (
      tester,
    ) async {
      final boundaryKey = GlobalKey();
      var width = 200.0;
      late StateSetter resize;
      await tester.pumpWidget(
        Directionality(
          textDirection: direction,
          child: Center(
            child: StatefulBuilder(
              builder: (context, setState) {
                resize = setState;
                return RepaintBoundary(
                  key: boundaryKey,
                  child: ColoredBox(
                    color: const Color(0xFF0000FF),
                    child: SizedBox(
                      width: width,
                      height: 40,
                      child: const AppFadingScroll(
                        child: SizedBox(
                          width: 600,
                          height: 40,
                          child: ColoredBox(color: Color(0xFFFF0000)),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      Future<List<int>> redAtEdges() async => (await tester.runAsync(() async {
        final boundary =
            boundaryKey.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 1);
        final bytes = (await image.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        ))!;
        final result = [
          bytes.getUint8(20 * image.width * 4),
          bytes.getUint8((20 * image.width + image.width - 1) * 4),
        ];
        image.dispose();
        return result;
      }))!;

      final initial = await redAtEdges();
      expect(initial[direction == TextDirection.ltr ? 0 : 1], 255);
      expect(initial[direction == TextDirection.ltr ? 1 : 0], lessThan(30));
      final position = tester
          .state<ScrollableState>(find.byType(Scrollable))
          .position;
      position.jumpTo(200);
      await tester.pumpAndSettle();
      expect(await redAtEdges(), everyElement(lessThan(30)));
      position.jumpTo(position.maxScrollExtent);
      await tester.pumpAndSettle();
      final end = await redAtEdges();
      expect(end[direction == TextDirection.ltr ? 1 : 0], 255);
      expect(end[direction == TextDirection.ltr ? 0 : 1], lessThan(30));
      resize(() => width = 700);
      await tester.pumpAndSettle();
      expect(position.maxScrollExtent, 0);
      // All content is visible, so the former fading edge is fully opaque.
      final fitted = await redAtEdges();
      expect(fitted[direction == TextDirection.ltr ? 0 : 1], 255);
      expect(tester.takeException(), isNull);
    });
  }
}
