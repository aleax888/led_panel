import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_colors.dart';
import 'package:led_panel/theme/constants/app_typography.dart';

/// Model class representing the configuration for text display on the LED panel.
class TextConfigModel {
  /// The message to be displayed on the LED panel.
  final String message;

  /// The color of the text, represented as a [Color].
  final Color color;

  /// Font size as a fraction of the panel height.
  final double fontSize;
  int get fontSizePercent => (fontSize * 100).round();

  /// The font family used for the text, determining its style.
  final String fontFamily;

  /// Glow radius as a fraction of the resolved font size.
  final double glowRadius;
  int get glowRadiusPercent => (glowRadius * 100).round();

  const TextConfigModel({
    this.message = 'HELLO WORLD!',
    this.color = AppColors.primary,
    this.fontSize = 0.4,
    this.fontFamily = AppTypography.fontPixelifySans,
    this.glowRadius = 0.13,
  }) : assert(fontSize >= 0 && fontSize <= 1.2),
       assert(glowRadius >= 0 && glowRadius <= 1);

  TextConfigModel copyWith({
    String? message,
    Color? color,
    double? fontSize,
    String? fontFamily,
    double? glowRadius,
  }) {
    return TextConfigModel(
      message: message ?? this.message,
      color: color ?? this.color,
      fontSize: fontSize ?? this.fontSize,
      fontFamily: fontFamily ?? this.fontFamily,
      glowRadius: glowRadius ?? this.glowRadius,
    );
  }

  factory TextConfigModel.fromJson(Map<String, dynamic> json) {
    return TextConfigModel(
      message: json['message'] as String? ?? 'HELLO WORLD!',
      color: json['color'] != null
          ? Color(json['color'] as int)
          : AppColors.primary,
      fontSize: (json['font_size'] as num?)?.toDouble() ?? 0.4,
      fontFamily:
          json['font_family'] as String? ?? AppTypography.fontPixelifySans,
      glowRadius: (json['glow_radius'] as num?)?.toDouble() ?? 0.13,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'color': color.toARGB32(),
      'font_size': fontSize,
      'font_family': fontFamily,
      'glow_radius': glowRadius,
    };
  }

  bool isEqual(TextConfigModel other) {
    return message == other.message &&
        color == other.color &&
        fontSize == other.fontSize &&
        fontFamily == other.fontFamily &&
        glowRadius == other.glowRadius;
  }
}
