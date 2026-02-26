import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';

class InvoiceSettingsShimmerWidget extends StatelessWidget {
  const InvoiceSettingsShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(8.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Subtitle shimmer
          Shimmer.fromColors(
            baseColor: context.appThemeColors.surface,
            highlightColor: context.appThemeColors.surface.withValues(alpha: 0.5),
            child: Container(
              width: 200.w,
              height: 14.h,
              decoration: BoxDecoration(
                color: context.appThemeColors.surface,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ),
          SizedBox(height: 24.h),
          // Reference section shimmer
          _buildSectionShimmer(context),
          SizedBox(height: 24.h),
          // Reference configuration shimmer
          _buildSectionShimmer(context),
          SizedBox(height: 24.h),
          // Terms and conditions shimmer
          _buildSectionShimmer(context),
          SizedBox(height: 24.h),
          // Internal notes shimmer
          _buildSectionShimmer(context),
          SizedBox(height: 24.h),
          // Email reminders shimmer
          _buildSectionShimmer(context),
          SizedBox(height: 24.h),
          // Buttons shimmer
          Row(
            children: [
              Expanded(
                child: Shimmer.fromColors(
                  baseColor: context.appThemeColors.surface,
                  highlightColor: context.appThemeColors.surface.withValues(alpha: 0.5),
                  child: Container(
                    height: 56.h,
                    decoration: BoxDecoration(
                      color: context.appThemeColors.surface,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Shimmer.fromColors(
                  baseColor: context.appThemeColors.surface,
                  highlightColor: context.appThemeColors.surface.withValues(alpha: 0.5),
                  child: Container(
                    height: 56.h,
                    decoration: BoxDecoration(
                      color: context.appThemeColors.surface,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionShimmer(BuildContext context) {
    final c = context.appThemeColors;
    return Shimmer.fromColors(
      baseColor: c.surface,
      highlightColor: c.surface.withValues(alpha: 0.5),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: c.border.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 150.w,
              height: 16.h,
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            SizedBox(height: 16.h),
            Container(
              width: double.infinity,
              height: 14.h,
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              width: double.infinity,
              height: 14.h,
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

