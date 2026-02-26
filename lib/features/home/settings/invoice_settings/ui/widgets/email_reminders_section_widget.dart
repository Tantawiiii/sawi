import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';

class EmailRemindersSectionWidget extends StatefulWidget {
  const EmailRemindersSectionWidget({
    super.key,
    required this.controller,
  });

  final TextEditingController controller;

  @override
  State<EmailRemindersSectionWidget> createState() =>
      _EmailRemindersSectionWidgetState();
}

class _EmailRemindersSectionWidgetState
    extends State<EmailRemindersSectionWidget> {
  int get _emailReminderDays =>
      int.tryParse(widget.controller.text) ?? 7;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.appThemeColors.border.withOpacity(0.3), width: 1),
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
                  color: AppColors.secondary.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.email_outlined,
                  color: AppColors.secondary,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Email Reminders',
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            'Email reminder',
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 16.h),
          Container(
            decoration: BoxDecoration(
              color: context.appThemeColors.surfaceVariant,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: context.appThemeColors.border, width: 1.5),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: widget.controller,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                    style: TextStyle(
                      color: context.appThemeColors.textPrimary,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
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
                      onTap: () {
                        final currentValue = _emailReminderDays;
                        widget.controller.text = (currentValue + 1).toString();
                        setState(() {});
                      },
                      child: Container(
                        padding: EdgeInsets.all(4.w),
                        child: Icon(
                          Icons.arrow_drop_up,
                          color: context.appThemeColors.textSecondary,
                          size: 24.sp,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        final currentValue = _emailReminderDays;
                        if (currentValue > 0) {
                          widget.controller.text = (currentValue - 1).toString();
                          setState(() {});
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.all(4.w),
                        child: Icon(
                          Icons.arrow_drop_down,
                          color: context.appThemeColors.textSecondary,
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
          SizedBox(height: 4.h),
          Text(
            'Enter how many days to send email reminder to client',
            style: TextStyle(
              color: context.appThemeColors.textTertiary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.secondary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: AppColors.secondary.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Preview: Email reminder',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Center(
                    child: Text(
                      '$_emailReminderDays days',
                      style: TextStyle(
                        color: context.appThemeColors.textPrimary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

