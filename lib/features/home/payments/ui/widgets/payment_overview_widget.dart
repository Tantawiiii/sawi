import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sawi/core/constant/app_assets.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';

class PaymentOverviewWidget extends StatelessWidget {
  final double totalAmount;
  final int pendingInvoicesCount;

  const PaymentOverviewWidget({
    super.key,
    required this.totalAmount,
    required this.pendingInvoicesCount,
  });

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final c = context.appThemeColors;
    final formattedAmount = totalAmount.toStringAsFixed(2).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: c.border.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 56.w,
            height: 56.h,
            decoration: BoxDecoration(
              color: AppColors.secondary,
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: SvgPicture.asset(AppAssets.sarWhiteSvg,),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  loc.paymentOverview,
                  style: TextStyle(
                    color: c.textSecondary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '${loc.sar} $formattedAmount',
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '${loc.totalPendingInvoices} ($pendingInvoicesCount)',
                  style: TextStyle(
                    color: c.textTertiary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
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
