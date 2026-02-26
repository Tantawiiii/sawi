import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import 'client_card_shimmer_widget.dart';

class ClientsListShimmerWidget extends StatelessWidget {
  const ClientsListShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(8.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search filter shimmer
          Shimmer.fromColors(
            baseColor: context.appThemeColors.surface,
            highlightColor: context.appThemeColors.surface.withOpacity(0.5),
            child: Container(
              height: 200.h,
              decoration: BoxDecoration(
                color: context.appThemeColors.surface,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: context.appThemeColors.border.withOpacity(0.3),
                  width: 1,
                ),
              ),
            ),
          ),
          SizedBox(height: 24.h),
          // Client cards shimmer
          ...List.generate(3, (index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: const ClientCardShimmerWidget(),
            );
          }),
        ],
      ),
    );
  }
}

