import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../../models/invoice_sumary_card_model.dart';

class InvoiceSummaryCardsWidget extends StatelessWidget {
  final List<InvoiceSummaryCard> summaryCards;

  const InvoiceSummaryCardsWidget({super.key, required this.summaryCards});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: summaryCards.asMap().entries.map((entry) {
        final index = entry.key;
        final card = entry.value;
        final content = _buildSummaryCard(context, card);
        return Padding(
          padding: EdgeInsets.only(
            bottom: index == summaryCards.length - 1 ? 0 : 12.h,
          ),
          child: card.onTap != null
              ? InkWell(
                  onTap: card.onTap,
                  borderRadius: BorderRadius.circular(16.r),
                  child: content,
                )
              : content,
        );
      }).toList(),
    );
  }

  Widget _buildSummaryCard(BuildContext context, InvoiceSummaryCard card) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.appThemeColors.border.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: AppColors.secondary,
              shape: BoxShape.circle,
            ),
            child: card.svgAsset != null
                ? Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: SvgPicture.asset(card.svgAsset!),
                  )
                : Icon(card.icon, color: Colors.white, size: 24.sp),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card.title ?? '',
                  style: TextStyle(
                    color: context.appThemeColors.textSecondary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (card.amount != null) ...[
                  SizedBox(height: 8.h),
                  Text(
                    '${loc.sar} ${card.amount!.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                    style: TextStyle(
                      color: context.appThemeColors.textPrimary,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
                if (card.total != null) ...[
                  SizedBox(height: 4.h),
                  Text(
                    '${loc.total} (${card.total})',
                    style: TextStyle(
                      color: context.appThemeColors.textTertiary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
