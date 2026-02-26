import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_liquid_glass/liquid_glass.dart';

import '../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../models/onboarding_page_data.dart';

class OnboardingCard extends StatelessWidget {
  const OnboardingCard({super.key, required this.page});

  final OnboardingPageData page;

  @override
  Widget build(BuildContext context) {
    return LiquidGlassCard(
      config: LiquidGlassConfig(
        borderRadius: BorderRadius.circular(32.r),
        blurAmount: 10,
        opacity: 0.15,
        baseColor: context.appThemeColors.surface,
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 28.h),
        decoration: BoxDecoration(
          color: context.appThemeColors.surface.withOpacity(0.85),
          borderRadius: BorderRadius.circular(32.r),
          border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowDark.withOpacity(0.4),
              blurRadius: 40,
              offset: const Offset(0, 24),
              spreadRadius: 0,
            ),
            BoxShadow(
              color: Colors.white.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -10),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              page.cardTitle,
              style: TextStyle(
                color: context.appThemeColors.textPrimary,
                fontSize: 24.sp,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
                height: 1.3,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              page.cardBody,
              style: TextStyle(
                color: context.appThemeColors.textSecondary.withOpacity(0.9),
                fontSize: 15.sp,
                height: 1.6,
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
