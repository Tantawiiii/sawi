import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:barcode/barcode.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';

class BarcodePreviewWidget extends StatelessWidget {
  const BarcodePreviewWidget({
    super.key,
    required this.includeSellingPrice,
    required this.includeProductName,
    required this.includeCompanyName,
    required this.includeSerialNumber,
  });

  final bool includeSellingPrice;
  final bool includeProductName;
  final bool includeCompanyName;
  final bool includeSerialNumber;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    // Generate a simple sample barcode using the `barcode` package.
    final Barcode code128 = Barcode.code128();
    final String barcodeSvg = code128.toSvg(
      loc.sampleSerialNumber,
      width: 300,
      height: 80,
      drawText: false,
    );

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surfaceVariant.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.appThemeColors.border.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            loc.barcodePreview,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 20.h),
          Container(
            height: 80.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Center(
              child: SvgPicture.string(
                barcodeSvg,
                fit: BoxFit.contain,
              ),
            ),
          ),
          if (includeSellingPrice) ...[
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                '99.99 ${loc.sar}',
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
          if (includeProductName) ...[
            SizedBox(height: 12.h),
            Text(
              '${loc.productName}: ${loc.sampleProduct}',
              style: TextStyle(
                color: context.appThemeColors.textPrimary,
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
          if (includeSerialNumber) ...[
            SizedBox(height: 4.h),
            Text(
              '${loc.serial}: ${loc.sampleSerialNumber}',
              style: TextStyle(
                color: context.appThemeColors.textPrimary,
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
