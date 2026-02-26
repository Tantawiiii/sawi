import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';

class TaxItem {
  final String name;
  final double percentage;

  TaxItem({required this.name, required this.percentage});
}

class TaxListTableWidget extends StatelessWidget {
  const TaxListTableWidget({
    super.key,
    required this.taxes,
    required this.onSelect,
  });

  final List<TaxItem> taxes;
  final Function(int index) onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.appThemeColors.border.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        children: [
          _buildHeader(context),
          ...taxes.asMap().entries.map((entry) {
            final index = entry.key;
            final tax = entry.value;
            return _buildRow(context, tax, index, isLast: index == taxes.length - 1);
          }),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final c = context.appThemeColors;
    final loc = LocalizationProvider.localizationsOf(context);
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: c.surfaceVariant,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              loc.name,
              style: TextStyle(
                color: c.textSecondary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              loc.percentageHeader,
              style: TextStyle(
                color: c.textSecondary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              loc.options,
              style: TextStyle(
                color: c.textSecondary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(BuildContext context, TaxItem tax, int index, {required bool isLast}) {
    final c = context.appThemeColors;
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: c.border.withValues(alpha: 0.3),
            width: isLast ? 0 : 1,
          ),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onSelect(index),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    tax.name,
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      '+${tax.percentage.toStringAsFixed(1)}',
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        LocalizationProvider.localizationsOf(context).select,
                        style: TextStyle(
                          color: c.textPrimary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: c.textSecondary,
                        size: 14.sp,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

