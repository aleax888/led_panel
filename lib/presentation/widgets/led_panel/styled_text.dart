import 'package:flutter/material.dart';
import 'package:led_panel/data/models/led_panel/text_config_model.dart';

/// A widget that displays styled text.
class StyledText extends StatelessWidget {
  final double panelHeight;
  final TextConfigModel textConfig;
  final int? maxLines;

  const StyledText({
    super.key,
    required this.panelHeight,
    required this.textConfig,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    // Styled text ----------------------------------------------
    final fontSize = textConfig.fontSize * panelHeight;
    return Text(
      textConfig.message,
      maxLines: maxLines,
      style: TextStyle(
        color: textConfig.color,
        fontSize: fontSize,
        fontFamily: textConfig.fontFamily,
        shadows: [
          Shadow(
            color: textConfig.color,
            blurRadius: textConfig.glowRadius * fontSize,
          ),
        ],
      ),
      textAlign: .center,
    );
  }
}
