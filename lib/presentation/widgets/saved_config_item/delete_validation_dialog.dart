import 'package:flutter/material.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';

/// Displays a dialog for confirming deletion of a saved configuration.
class DeleteValidationDialog extends StatelessWidget {
  const DeleteValidationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        context.locale.deleteConfiguration,
        style: context.textTheme.titleLarge,
      ),
      content: Text(
        context.locale.deleteConfigurationMessage,
        style: context.textTheme.bodyMedium,
      ),
      actions: [
        // Cancel ----------------------------------------------
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(context.locale.cancel),
        ),

        // Delete ----------------------------------------------
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          style: ElevatedButton.styleFrom(
            backgroundColor: context.colors.error,
            foregroundColor: context.colors.onError,
          ),
          child: Text(context.locale.delete),
        ),
      ],
    );
  }
}
