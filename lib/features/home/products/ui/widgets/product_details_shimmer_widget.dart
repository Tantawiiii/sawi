import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';

class ProductDetailsShimmerWidget extends StatelessWidget {
  const ProductDetailsShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          _buildShimmerCard(context, height: 100.h),
          SizedBox(height: 24.h),
          _buildShimmerCard(context, height: 200.h),
          SizedBox(height: 24.h),
          _buildShimmerCard(context, height: 150.h),
        ],
      ),
    );
  }

  Widget _buildShimmerCard(BuildContext context, {required double height}) {
    final c = context.appThemeColors;
    return Shimmer.fromColors(
      baseColor: c.surfaceVariant,
      highlightColor: c.surface,
      child: Container(
        width: double.infinity,
        height: height,
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
    );
  }
}

