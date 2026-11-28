import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:led_panel/theme/palettes/app_status_colors.dart';
import 'package:led_panel/theme/constants/app_radius.dart';
import 'package:led_panel/theme/constants/app_spacing.dart';
import 'package:led_panel/utils/extensions/context_extension.dart';
import 'package:led_panel/utils/global_context.dart';

/// A utility class for displaying toast messages with different styles (success, warning, error, info) using a global context.
class ToastHandler {
  ToastHandler._();

  static FToast? _fToast;

  static BuildContext get _context {
    final context = GlobalContext.globalContext;

    if (context == null) {
      throw StateError('The global navigator context is not available.');
    }

    return context;
  }

  static AppStatusColors get _status =>
      _context.theme.extension<AppStatusColors>()!;

  static void showSuccess(String message) {
    _show(
      message: message,
      color: _status.success,
      icon: Icons.check_circle,
      foregroundColor: _status.onSuccess,
    );
  }

  static void showWarning(String message) {
    _show(
      message: message,
      color: _status.warning,
      icon: Icons.warning,
      foregroundColor: _status.onWarning,
    );
  }

  static void showError(String message) {
    _show(
      message: message,
      color: _context.colors.error,
      icon: Icons.error,
      foregroundColor: _context.colors.onError,
    );
  }

  static void showInfo(String message) {
    _show(
      message: message,
      color: _status.info,
      icon: Icons.info,
      foregroundColor: _status.onInfo,
    );
  }

  static void _show({
    required String message,
    required Color color,
    required IconData icon,
    required Color foregroundColor,
  }) => (_fToast ??= FToast()..init(_context)).showToast(
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: AppRadius.borderRadiusMd,
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          Icon(icon, color: foregroundColor),
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Text(
              message,
              style: GlobalContext.globalContext?.textTheme.bodyMedium
                  ?.copyWith(color: foregroundColor),
            ),
          ),
        ],
      ),
    ),
    gravity: ToastGravity.TOP,
    toastDuration: const Duration(seconds: 3),
  );
}
