import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/utils/panel_size_handler.dart';

void main() {
  testWidgets('preview subtracts horizontal padding before scaling', (
    tester,
  ) async {
    late FixedDimensions size;
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(size: Size(400, 800)),
        child: Builder(
          builder: (context) {
            size = PanelSizehandler.getFixedDimensions(
              context,
              const EdgeInsets.symmetric(horizontal: 20),
              2,
            );
            return const SizedBox();
          },
        ),
      ),
    );
    expect(size.width, 180);
    expect(size.height, 90);
    expect(size.proportion, 0.225);
  });
}
