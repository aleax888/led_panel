import 'package:flutter/widgets.dart';

abstract class BubblePositionRepository {
  Future<Alignment?> getPosition();
  Future<void> savePosition(Alignment position);
}
