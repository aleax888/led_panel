import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'bubble_position_repository.dart';

class SharedPrefsBubblePositionRepository implements BubblePositionRepository {
  static const _key = 'bubble_position';

  @override
  Future<Alignment?> getPosition() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.get(_key);
    if (value is! List || value.length != 2) return null;
    final [side, height] = value;
    if ((side != 'left' && side != 'right') || height is! String) return null;
    final y = double.tryParse(height);
    if (y == null || !y.isFinite || y.abs() > 1) return null;
    return Alignment(side == 'left' ? -1 : 1, y);
  }

  @override
  Future<void> savePosition(Alignment position) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, [
      position.x < 0 ? 'left' : 'right',
      position.y.toString(),
    ]);
  }
}
