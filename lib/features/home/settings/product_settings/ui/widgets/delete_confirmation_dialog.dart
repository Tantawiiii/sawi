import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  const DeleteConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onConfirm,
  });

  final String title;
  final String message;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);

    return AlertDialog(
      backgroundColor: context.appThemeColors.surface,
      title: Text(
        title,
        style: TextStyle(
          color: context.appThemeColors.textPrimary,
          fontSize: 16.sp,
        ),
      ),
      content: Text(
        message,
        style: TextStyle(
          color: context.appThemeColors.textSecondary,
          fontSize: 14.sp,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            loc.cancel,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            onConfirm();
            Navigator.of(context).pop();
          },
          child: Text(
            loc.delete,
            style: const TextStyle(color: AppColors.error),
          ),
        ),
      ],
    );
  }
}

