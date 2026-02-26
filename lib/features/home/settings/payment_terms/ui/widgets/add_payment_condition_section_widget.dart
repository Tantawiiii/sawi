import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';

class AddPaymentConditionSectionWidget extends StatelessWidget {
  const AddPaymentConditionSectionWidget({
    super.key,
    required this.paymentConditionController,
    required this.numberOfDaysController,
    required this.descriptionController,
  });

  final TextEditingController paymentConditionController;
  final TextEditingController numberOfDaysController;
  final TextEditingController descriptionController;

  @override
  Widget build(BuildContext context) {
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
                  border: Border.all(
                    color: AppColors.secondary,
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.add,
                  color: AppColors.secondary,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                LocalizationProvider.localizationsOf(context).addPaymentCondition,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          _buildPaymentConditionField(context),
          SizedBox(height: 20.h),
          _buildNumberOfDaysField(context),
          SizedBox(height: 20.h),
          _buildDescriptionField(context),
        ],
      ),
    );
  }

  Widget _buildPaymentConditionField(BuildContext context) {
    final c = context.appThemeColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocalizationProvider.localizationsOf(context).paymentCondition,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: paymentConditionController,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: LocalizationProvider.localizationsOf(context).enterPaymentConditionName,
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
        SizedBox(height: 4.h),
        Text(
          LocalizationProvider.localizationsOf(context).paymentConditionExample,
          style: TextStyle(
            color: c.textTertiary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildNumberOfDaysField(BuildContext context) {
    final c = context.appThemeColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocalizationProvider.localizationsOf(context).numberOfDaysDue,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: numberOfDaysController,
          keyboardType: TextInputType.number,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: LocalizationProvider.localizationsOf(context).enterNumberOfDays,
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
        SizedBox(height: 4.h),
        Text(
          LocalizationProvider.localizationsOf(context).daysAfterIssuingInvoicePaymentIsDue,
          style: TextStyle(
            color: c.textTertiary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildDescriptionField(BuildContext context) {
    final c = context.appThemeColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocalizationProvider.localizationsOf(context).paymentTermDescription,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: descriptionController,
          maxLines: 3,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: LocalizationProvider.localizationsOf(context).enterDescriptionOptional,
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
        SizedBox(height: 4.h),
        Text(
          LocalizationProvider.localizationsOf(context).addShortDescriptionToClarifyPaymentTerm,
          style: TextStyle(
            color: c.textTertiary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

