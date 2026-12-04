import 'package:flutter/material.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

/// Indicador de posición sobre una imagen o un degradado del usuario.
class AlignmentMarker extends StatelessWidget {
  const AlignmentMarker({super.key});

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: ShapeDecoration(
      color: context.colors.tertiaryContainer,
      shape: CircleBorder(side: BorderSide(color: context.colors.outline)),
    ),
    child: Icon(
      Icons.my_location,
      size: AppSizes.iconMd,
      color: context.colors.onTertiaryContainer,
    ),
  );
}
