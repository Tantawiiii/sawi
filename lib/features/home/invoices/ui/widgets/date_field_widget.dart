import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';

/// Tappable date field for issue/due date in create invoice form.
class DateFieldWidget extends StatelessWidget {
  const DateFieldWidget({
    super.key,
    required this.label,
    this.date,
    required this.onTap,
    this.selectDateHint,
  });

  final String label;
  final DateTime? date;
  final VoidCallback onTap;
  final String? selectDateHint;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final hint = selectDateHint ?? loc.selectDate;
    final c = context.appThemeColors;

    return Bounce(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: c.border.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: c.textSecondary,
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  date != null
                      ? '${date!.day}/${date!.month}/${date!.year}'
                      : hint,
                  style: TextStyle(
                    color: date != null ? c.textPrimary : c.textSecondary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Icon(
              Icons.calendar_today,
              color: c.textSecondary,
              size: 20.sp,
            ),
          ],
        ),
      ),
    );
  }
}
