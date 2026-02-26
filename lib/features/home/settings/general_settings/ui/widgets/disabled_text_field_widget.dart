import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';

class DisabledTextFieldWidget extends StatelessWidget {
  const DisabledTextFieldWidget({
    super.key,
    required this.label,
    required this.controller,
    required this.helperText,
  });

  final String label;
  final TextEditingController controller;
  final String helperText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: context.appThemeColors.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          enabled: false,
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: context.appThemeColors.surfaceVariant,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            suffixIcon: Icon(
              Icons.block,
              color: context.appThemeColors.textTertiary,
              size: 20.sp,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: context.appThemeColors.border, width: 1.5),
              borderRadius: BorderRadius.circular(14.r),
            ),
            disabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: context.appThemeColors.border, width: 1.5),
              borderRadius: BorderRadius.circular(14.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: context.appThemeColors.border, width: 1.5),
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          helperText,
          style: TextStyle(
            color: context.appThemeColors.textTertiary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

