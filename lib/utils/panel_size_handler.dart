import 'package:flutter/material.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

/// A utility class for calculating fixed dimensions for a panel based on the screen size, padding, and a specified relation.
class PanelSizehandler {
  const PanelSizehandler._();

  static FixedDimensions getFixedDimensions(
    BuildContext context, [
    EdgeInsets padding = EdgeInsets.zero,
    double relation = 1,
  ]) {
    final screenWidth = context.screenSize.width;
    final screenHeight = context.screenSize.height;

    final fixedPanelWidth = (screenWidth - padding.horizontal) / relation;
    final fixedPanelHeight = (fixedPanelWidth * screenWidth) / screenHeight;

    return FixedDimensions(width: fixedPanelWidth, height: fixedPanelHeight);
  }
}

class FixedDimensions {
  final double width;
  final double height;

  const FixedDimensions({required this.width, required this.height});
}
