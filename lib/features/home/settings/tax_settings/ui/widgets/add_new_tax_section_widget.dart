import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';

class AddNewTaxSectionWidget extends StatelessWidget {
  const AddNewTaxSectionWidget({
    super.key,
    required this.arabicNameController,
    required this.englishNameController,
    required this.percentageController,
    required this.onPercentageIncrement,
    required this.onPercentageDecrement,

  });

  final TextEditingController arabicNameController;
  final TextEditingController englishNameController;
  final TextEditingController percentageController;
  final VoidCallback onPercentageIncrement;
  final VoidCallback onPercentageDecrement;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.appThemeColors.border.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.add,
                  color: AppColors.secondary,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                loc.addNewTax,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          _buildTextField(
            context,
            label: loc.arabicName,
            controller: arabicNameController,
            hint: loc.enterTaxNameInArabic,
          ),
          SizedBox(height: 16.h),
          _buildTextField(
            context,
            label: loc.englishName,
            controller: englishNameController,
            hint: loc.enterTaxNameInEnglish,
          ),
          SizedBox(height: 16.h),
          _buildPercentageField(context),
        ],
      ),
    );
  }

  Widget _buildTextField(
    BuildContext context, {
    required String label,
    required TextEditingController controller,
    required String hint,
  }) {
    final c = context.appThemeColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: c.textTertiary,
              fontSize: 15.sp,
            ),
            filled: true,
            fillColor: c.surfaceVariant,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: c.border, width: 1.5),
              borderRadius: BorderRadius.circular(14.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPercentageField(BuildContext context) {
    final c = context.appThemeColors;
    final loc = LocalizationProvider.localizationsOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.percentage,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            color: c.surfaceVariant,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: c.border, width: 1.5),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: percentageController,
                  keyboardType: TextInputType.number,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    hintText: loc.enterTaxRate,
                    hintStyle: TextStyle(
                      color: c.textTertiary,
                      fontSize: 15.sp,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: onPercentageIncrement,
                    child: Container(
                      padding: EdgeInsets.all(4.w),
                      child: Icon(
                        Icons.arrow_drop_up,
                        color: c.textSecondary,
                        size: 24.sp,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: onPercentageDecrement,
                    child: Container(
                      padding: EdgeInsets.all(4.w),
                      child: Icon(
                        Icons.arrow_drop_down,
                        color: c.textSecondary,
                        size: 24.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 8.w),
            ],
          ),
        ),
      ],
    );
  }
}
