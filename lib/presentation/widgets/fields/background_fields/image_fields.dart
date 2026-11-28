import 'package:led_panel/presentation/widgets/input_label.dart';
import 'package:led_panel/presentation/widgets/fields/background_fields/image_frame_editor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:led_panel/bloc/configs/backgrounds/image/image_cubit.dart';
import 'package:led_panel/data/models/led_panel/background_configs/background_config_model.dart';
import 'package:led_panel/presentation/widgets/fields/background_fields/background_fields.dart';
import 'package:led_panel/theme/constants/app_sizes.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:led_panel/utils/image_getter.dart';

/// Class that builds the image fields for the image background configuration.
class ImageFields implements BackgroundFields {
  const ImageFields();

  @override
  List<Widget> build(
    BuildContext context,
    void Function(BackgroundConfigModel) sync,
  ) {
    final imageCubit = context.watch<ImageCubit>();
    imageCubit.stream.listen((state) {
      sync(state.config);
    });
    final config = imageCubit.state.config;

    void updateUrl(String? url) {
      if (context.mounted && url != null && url.trim().isNotEmpty) {
        imageCubit.onUrlChanged(url.trim());
      }
    }

    return [
      InputLabel(
        label: context.locale.backgroundImage,
        help: context.locale.imageHelp,
        child: Row(
          children: [
            // Image from camera ----------------------------------------------
            Expanded(
              child: Container(
                width: .infinity,
                height: AppSizes.buttonHeightXl,
                padding: AppSpacing.screenPadding,
                child: ElevatedButton(
                  onPressed: () async =>
                      updateUrl(await ImagePickerService.fromCamera()),
                  child: Icon(Icons.camera_alt_outlined, size: AppSizes.iconLg),
                ),
              ),
            ),
            // Image from gallery ----------------------------------------------
            Expanded(
              child: Container(
                width: .infinity,
                height: AppSizes.buttonHeightXl,
                padding: AppSpacing.screenPadding,
                child: ElevatedButton(
                  onPressed: () async =>
                      updateUrl(await ImagePickerService.fromGallery()),
                  child: Icon(
                    Icons.photo_library_outlined,
                    size: AppSizes.iconLg,
                  ),
                ),
              ),
            ),
            // Image from internet ----------------------------------------------
            Expanded(
              child: Container(
                width: .infinity,
                height: AppSizes.buttonHeightXl,
                padding: AppSpacing.screenPadding,
                child: ElevatedButton(
                  onPressed: () async => updateUrl(
                    await showDialog<String?>(
                      context: context,
                      builder: (_) => _GetUrlDialog(),
                    ),
                  ),
                  child: Icon(Icons.link, size: AppSizes.iconLg),
                ),
              ),
            ),
          ],
        ),
      ),
      if (config.url?.trim().isNotEmpty == true)
        ImageFrameEditor(
          config: config,
          onAlignmentChanged: imageCubit.onAlignmentChanged,
          onZoomChanged: imageCubit.onZoomChanged,
          onOpacityChanged: imageCubit.onOpacityChanged,
        ),
    ];
  }

  @override
  BackgroundConfigModel currentConfig(BuildContext context) =>
      context.read<ImageCubit>().state.config;
}

/// Displays a dialog for confirming deletion of a saved configuration.
class _GetUrlDialog extends StatelessWidget {
  final TextEditingController controller = TextEditingController();
  _GetUrlDialog();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        context.locale.fromNetwork,
        style: context.textTheme.titleMedium,
      ),
      content: InputLabel(
        label: 'URL',
        help: context.locale.urlHelp,
        child: TextFormField(
          controller: controller,
          maxLines: 2,
          minLines: 1,
          decoration: InputDecoration(hintText: context.locale.pasteYourUrl),
        ),
      ),
      actionsPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      actions: [
        // Cancel ----------------------------------------------
        TextButton(
          onPressed: () => Navigator.pop(context, null),
          child: Text(
            context.locale.cancel,
            style: context.textTheme.labelLarge,
          ),
        ),

        // Done ----------------------------------------------
        ElevatedButton(
          onPressed: () => Navigator.pop(context, controller.text),
          child: Text(
            context.locale.done,
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colors.onPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
