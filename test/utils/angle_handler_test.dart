import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:led_panel/utils/angle_handler.dart';

void main() {
  test('converts signed degrees and radians', () {
    expect(AngleHandler.degreesToRadians(-90), closeTo(-pi / 2, 1e-12));
    expect(AngleHandler.radiansToDegrees(pi / 4), closeTo(45, 1e-12));
  });
}
