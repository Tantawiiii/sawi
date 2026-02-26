import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';
import '../../../../../../core/shared/widgets/primary_button.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';

class InvoiceActionButtonsWidget extends StatelessWidget {
  const InvoiceActionButtonsWidget({
    super.key,
    required this.onDiscard,
    required this.onSave,
  });

  final VoidCallback onDiscard;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Row(
      children: [
        Expanded(
          child: PrimaryButton(
            title: loc.discard,
            onPressed: onDiscard,
            leadingIcon: Icons.undo,
            backgroundColor: context.appThemeColors.surfaceVariant,
            foregroundColor: context.appThemeColors.textSecondary,
            height: 52.h,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: PrimaryButton(
            title: loc.saveUpdates,
            onPressed: onSave,
            leadingIcon: Icons.check,
            backgroundColor: AppColors.secondary,
            foregroundColor: context.appThemeColors.textPrimary,
            height: 52.h,
          ),
        ),
      ],
    );
  }
}

