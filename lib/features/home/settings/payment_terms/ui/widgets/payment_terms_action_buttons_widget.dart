import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';

class PaymentTermsActionButtonsWidget extends StatelessWidget {
  const PaymentTermsActionButtonsWidget({
    super.key,
    required this.onDiscard,
    required this.onSave,
    this.isLoading = false,
    this.isEditing = false,
  });

  final VoidCallback onDiscard;
  final VoidCallback onSave;
  final bool isLoading;
  final bool isEditing;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: onDiscard,
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
              side: BorderSide(color: context.appThemeColors.border, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              backgroundColor: context.appThemeColors.surfaceVariant,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.undo, color: context.appThemeColors.textSecondary, size: 18.sp),
                SizedBox(width: 6.w),
                Flexible(
                  child: Text(
                    loc.discard,
                    style: TextStyle(
                      color: context.appThemeColors.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isLoading ? null : onSave,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                backgroundColor: AppColors.secondary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              child: isLoading
                  ? SizedBox(
                      height: 20.h,
                      width: 20.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          context.appThemeColors.textPrimary,
                        ),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check, color: context.appThemeColors.textPrimary, size: 18.sp),
                        SizedBox(width: 6.w),
                        Flexible(
                          child: Text(
                            isEditing ? loc.update : loc.create,
                            style: TextStyle(
                              color: context.appThemeColors.textPrimary,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

