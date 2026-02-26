import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';

class PaginationDropdownWidget extends StatelessWidget {
  final int currentPageSize;
  final Function(int) onPageSizeChanged;
  final List<int> pageSizeOptions;

  const PaginationDropdownWidget({
    super.key,
    required this.currentPageSize,
    required this.onPageSizeChanged,
    this.pageSizeOptions = const [3, 5, 10, 20, 40],
  });

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              loc.totalViewInPage,
              style: TextStyle(
                color: context.appThemeColors.textSecondary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: DropdownButton<int>(
              value: currentPageSize,
              dropdownColor: context.appThemeColors.surface,
              underline: const SizedBox(),
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: context.appThemeColors.textPrimary,
                size: 20.sp,
              ),
              style: TextStyle(
                color: context.appThemeColors.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
              items: pageSizeOptions.map((int size) {
                return DropdownMenuItem<int>(
                  value: size,
                  child: Text(size.toString()),
                );
              }).toList(),
              onChanged: (int? newValue) {
                if (newValue != null) {
                  onPageSizeChanged(newValue);
                }
              },
            ),
          ),
          SizedBox(width: 8.w),
          Text(
            loc.perPage,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

