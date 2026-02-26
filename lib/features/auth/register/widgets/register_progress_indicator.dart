import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';

class RegisterProgressIndicator extends StatelessWidget {
  const RegisterProgressIndicator({
    super.key,
    required this.currentStep,
    required this.onStepTap,
  });

  final int currentStep;
  final Function(int) onStepTap;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    final steps = [
      localizations.stepCompany,
      localizations.stepLegal,
      localizations.stepAuth,
      localizations.stepBank,
      localizations.stepReview,
    ];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface.withOpacity(0.95),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.appThemeColors.border.withOpacity(0.3), width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: List.generate(steps.length, (index) {
          final isActive = index == currentStep;
          final isCompleted = index < currentStep;
          final number = index + 1;
          final label = steps[index];

          return Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Bounce(
                    onTap: () => onStepTap(index),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 40.w,
                          height: 40.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isCompleted
                                ? AppColors.success
                                : isActive
                                ? AppColors.primary
                                : Colors.white,
                            border: Border.all(
                              color: isCompleted
                                  ? AppColors.success
                                  : isActive
                                  ? AppColors.primary
                                  : context.appThemeColors.textSecondary.withOpacity(0.3),
                              width: 2,
                            ),
                            boxShadow: isActive || isCompleted
                                ? [
                                    BoxShadow(
                                      color:
                                          (isCompleted
                                                  ? AppColors.success
                                                  : AppColors.primary)
                                              .withOpacity(0.4),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                      spreadRadius: 2,
                                    ),
                                  ]
                                : null,
                          ),
                          child: Center(
                            child: isCompleted
                                ? Icon(
                                    Icons.check,
                                    color: AppColors.textOnPrimary,
                                    size: 20.sp,
                                  )
                                : Text(
                                    '$number',
                                    style: TextStyle(
                                      color: isActive
                                          ? context.appThemeColors.textPrimary
                                          : AppColors.primary,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          label,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.visible,
                          style: TextStyle(
                            color: isCompleted
                                ? AppColors.success
                                : isActive
                                ? AppColors.primary
                                : context.appThemeColors.textTertiary,
                            fontSize: 14.sp,
                            fontWeight: isActive || isCompleted
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (index < steps.length - 1)
                  Expanded(
                    child: Container(
                      height: 4,
                      margin: EdgeInsets.only(bottom: 10.h),
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppColors.success
                            : isActive
                            ? AppColors.primary
                            : context.appThemeColors.textTertiary.withOpacity(0.3),
                      ),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
