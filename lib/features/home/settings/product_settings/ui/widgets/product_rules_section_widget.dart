import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import 'yes_no_option_widget.dart';

class ProductRulesSectionWidget extends StatelessWidget {
  const ProductRulesSectionWidget({
    super.key,
    required this.allowRepeatedSerialNumber,
    required this.allowRepeatedBarcode,
    required this.onSerialNumberChanged,
    required this.onBarcodeChanged,
  });

  final bool allowRepeatedSerialNumber;
  final bool allowRepeatedBarcode;
  final Function(bool) onSerialNumberChanged;
  final Function(bool) onBarcodeChanged;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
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
              Icon(
                Icons.inventory_2_outlined,
                color: context.appThemeColors.textPrimary,
                size: 24.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                loc.productRules,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Text(
            loc.allowRepeatedProductSerialNumber,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              YesNoOptionWidget(
                isSelected: allowRepeatedSerialNumber,
                label: loc.yes,
                onTap: () => onSerialNumberChanged(true),
              ),
              SizedBox(width: 12.w),
              YesNoOptionWidget(
                isSelected: !allowRepeatedSerialNumber,
                label: loc.no,
                onTap: () => onSerialNumberChanged(false),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          Text(
            loc.allowRepeatedProductBarcode,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              YesNoOptionWidget(
                isSelected: allowRepeatedBarcode,
                label: loc.yes,
                onTap: () => onBarcodeChanged(true),
              ),
              SizedBox(width: 12.w),
              YesNoOptionWidget(
                isSelected: !allowRepeatedBarcode,
                label: loc.no,
                onTap: () => onBarcodeChanged(false),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

