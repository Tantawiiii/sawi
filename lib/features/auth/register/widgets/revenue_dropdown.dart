import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../models/revenue_range_model.dart';

class RevenueDropdown extends StatelessWidget {
  const RevenueDropdown({
    super.key,
    required this.selectedRevenueRangeId,
    required this.onChanged,
    this.revenueRanges,
    this.validator,
    this.isLoading = false,
  });

  final int? selectedRevenueRangeId;
  final Function(int?) onChanged;
  final List<RevenueRangeModel>? revenueRanges;
  final String? Function(int?)? validator;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    
    return Container(
      decoration: BoxDecoration(
        color: context.appThemeColors.surfaceVariant,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: context.appThemeColors.border, width: 1.5),
      ),
      child: DropdownButtonFormField<int>(
        value: selectedRevenueRangeId,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
        dropdownColor: context.appThemeColors.surface,
        style: TextStyle(
          color: context.appThemeColors.textPrimary,
          fontSize: 15.sp,
          fontWeight: FontWeight.w500,
        ),
        hint: Text(
          isLoading ? 'Loading...' : localizations.selectRevenueRange,
          style: TextStyle(color: context.appThemeColors.textTertiary, fontSize: 15.sp),
        ),
        icon: isLoading
            ? SizedBox(
                width: 20.w,
                height: 20.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primary,
                ),
              )
            : Icon(
                Icons.keyboard_arrow_down,
                color: context.appThemeColors.textSecondary,
                size: 24.sp,
              ),
        items: revenueRanges?.map((revenue) {
          return DropdownMenuItem<int>(
            value: revenue.id,
            child: Text(revenue.number),
          );
        }).toList(),
        onChanged: isLoading ? null : onChanged,
        validator: validator != null ? (value) => validator!(value) : null,
      ),
    );
  }
}
