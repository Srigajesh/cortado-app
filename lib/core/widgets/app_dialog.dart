import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../theme/app_typography.dart';

abstract final class AppDialog {
  /// Two-action confirmation. Returns true when confirmed.
  static Future<bool> confirm(
    BuildContext context, {
    required String title,
    String? message,
    required String confirmLabel,
    String cancelLabel = AppStrings.cancel,
    bool destructive = false,
  }) async {
    final r = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(title, style: AppTypography.h2Semi20),
        content: message == null
            ? null
            : Text(message, style: AppTypography.bodyLarge),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(cancelLabel, style: AppTypography.label),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              confirmLabel,
              style: AppTypography.label.copyWith(
                color: destructive ? AppColors.error : AppColors.orange,
              ),
            ),
          ),
        ],
      ),
    );
    return r ?? false;
  }
}
