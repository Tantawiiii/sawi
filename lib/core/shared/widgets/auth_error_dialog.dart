import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../constant/app_texts.dart';
import '../widgets/primary_button.dart';

class AuthErrorDialog extends StatelessWidget {
  const AuthErrorDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const AuthErrorDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [context.appThemeColors.surface, context.appThemeColors.surfaceVariant],
          ),
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: context.appThemeColors.border.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.error.withOpacity(0.2),
              blurRadius: 30,
              offset: const Offset(0, 10),
              spreadRadius: 5,
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 40,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80.w,
              height: 80.w,
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.15),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.error.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.lock_outline_rounded,
                size: 40.sp,
                color: AppColors.error,
              ),
            ),
            SizedBox(height: 24.h),
            // Title
            Text(
              AppTexts.sessionExpired,
              style: TextStyle(
                color: context.appThemeColors.textPrimary,
                fontSize: 24.sp,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            Text(
              AppTexts.sessionExpiredMessage,
              style: TextStyle(
                color: context.appThemeColors.textSecondary,
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),

            PrimaryButton(
              title: AppTexts.loginAgain,
              onPressed: () {
                Navigator.of(context).pop();
              },
              width: double.infinity,
              borderRadius: 16.r,
            ),
          ],
        ),
      ),
    );
  }
}
