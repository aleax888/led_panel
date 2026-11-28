import 'package:flutter/painting.dart';
import 'package:led_panel/data/enums/background_type_enum.dart';
import 'package:led_panel/data/models/led_panel/background_configs/background_config_model.dart';

/// Model class representing the configuration for an image background.
class ImageConfigModel implements BackgroundConfigModel {
  /// The type of background, which is set to [BackgroundTypeEnum.image].
  @override
  final BackgroundTypeEnum type = BackgroundTypeEnum.image;

  /// The URL of the image to be used as the background.
  final String? url;

  final Alignment alignment;
  final double zoom;
  final double opacity;

  const ImageConfigModel({
    this.url,
    this.alignment = Alignment.center,
    this.zoom = 1,
    this.opacity = 1,
  });

  @override
  ImageConfigModel copyWith({
    String? url,
    Alignment? alignment,
    double? zoom,
    double? opacity,
  }) {
    return ImageConfigModel(
      url: url ?? this.url,
      alignment: alignment ?? this.alignment,
      zoom: zoom ?? this.zoom,
      opacity: opacity ?? this.opacity,
    );
  }

  factory ImageConfigModel.fromJson(Map<String, dynamic> json) {
    return ImageConfigModel(
      url: json['url'] as String?,
      alignment: Alignment(
        (json['alignmentX'] as num? ?? 0).toDouble().clamp(-1, 1),
        (json['alignmentY'] as num? ?? 0).toDouble().clamp(-1, 1),
      ),
      zoom: (json['zoom'] as num? ?? 1).toDouble().clamp(1, 4),
      opacity: (json['opacity'] as num? ?? 1).toDouble().clamp(0, 1),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'url': url,
      'alignmentX': alignment.x,
      'alignmentY': alignment.y,
      'zoom': zoom,
      'opacity': opacity,
    };
  }

  @override
  bool isEqual(BackgroundConfigModel other) {
    return other is ImageConfigModel &&
        url == other.url &&
        alignment == other.alignment &&
        zoom == other.zoom &&
        opacity == other.opacity;
  }
}
