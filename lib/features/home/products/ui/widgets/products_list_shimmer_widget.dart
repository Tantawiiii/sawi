import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';

class ProductsListShimmerWidget extends StatelessWidget {
  const ProductsListShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(8.w),
      child: Column(
        children: List.generate(
          5,
          (index) => _buildShimmerCard(context),
        ),
      ),
    );
  }

  Widget _buildShimmerCard(BuildContext context) {
    final c = context.appThemeColors;
    return Shimmer.fromColors(
      baseColor: c.surfaceVariant,
      highlightColor: c.surface,
      child: Container(
        width: double.infinity,
        height: 150.h,
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
    );
  }
}

