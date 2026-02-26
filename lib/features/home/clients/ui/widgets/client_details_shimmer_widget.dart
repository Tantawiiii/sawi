import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';

class ClientDetailsShimmerWidget extends StatelessWidget {
  const ClientDetailsShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header shimmer
          _buildSectionShimmer(context),
          SizedBox(height: 24.h),
          // Basic info shimmer
          _buildSectionShimmer(context),
          SizedBox(height: 24.h),
          // Contact info shimmer
          _buildSectionShimmer(context),
          SizedBox(height: 24.h),
          // Financial info shimmer
          _buildSectionShimmer(context),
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
            // Title shimmer
            Container(
              width: 200.w,
              height: 18.h,
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            SizedBox(height: 16.h),
            // Info rows shimmer
            ...List.generate(4, (index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Container(
                        width: double.infinity,
                        height: 14.h,
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      flex: 3,
                      child: Container(
                        width: double.infinity,
                        height: 14.h,
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

