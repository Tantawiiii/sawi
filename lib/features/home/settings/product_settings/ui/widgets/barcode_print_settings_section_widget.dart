import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import 'barcode_preview_widget.dart';
import 'checkbox_option_widget.dart';

class BarcodePrintSettingsSectionWidget extends StatelessWidget {
  const BarcodePrintSettingsSectionWidget({
    super.key,
    required this.includeSellingPrice,
    required this.includeProductName,
    required this.includeCompanyName,
    required this.includeSerialNumber,
    required this.onSellingPriceChanged,
    required this.onProductNameChanged,
    required this.onCompanyNameChanged,
    required this.onSerialNumberChanged,
  });

  final bool includeSellingPrice;
  final bool includeProductName;
  final bool includeCompanyName;
  final bool includeSerialNumber;
  final Function(bool) onSellingPriceChanged;
  final Function(bool) onProductNameChanged;
  final Function(bool) onCompanyNameChanged;
  final Function(bool) onSerialNumberChanged;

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
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Icons.qr_code_scanner,
                  color: AppColors.secondary,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                loc.barcodePrintSettings,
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
            loc.selectWhatToIncludeInPrintedBarcodes,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 12.h),
          CheckboxOptionWidget(
            label: loc.sellingPrice,
            isSelected: includeSellingPrice,
            onTap: () => onSellingPriceChanged(!includeSellingPrice),
          ),
          SizedBox(height: 12.h),
          CheckboxOptionWidget(
            label: loc.productName,
            isSelected: includeProductName,
            onTap: () => onProductNameChanged(!includeProductName),
          ),
          SizedBox(height: 24.h),
          Text(
            loc.allowRepeatedProductBarcode,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 12.h),
          CheckboxOptionWidget(
            label: loc.companyName,
            isSelected: includeCompanyName,
            onTap: () => onCompanyNameChanged(!includeCompanyName),
          ),
          SizedBox(height: 12.h),
          CheckboxOptionWidget(
            label: loc.serialNumber,
            isSelected: includeSerialNumber,
            onTap: () => onSerialNumberChanged(!includeSerialNumber),
          ),
          SizedBox(height: 24.h),
          BarcodePreviewWidget(
            includeSellingPrice: includeSellingPrice,
            includeProductName: includeProductName,
            includeCompanyName: includeCompanyName,
            includeSerialNumber: includeSerialNumber,
          ),
        ],
      ),
    );
  }
}

