import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../../models/payment_model.dart';

// Cache for status colors
final _statusColorCache = <String, Color>{};

// Cache for formatted dates
final _dateFormatCache = <int, String>{};

// Cache for formatted currency
final _currencyFormatCache = <int, String>{};

class PaymentCardWidget extends StatelessWidget {
  final PaymentModel payment;
  final VoidCallback onTap;

  const PaymentCardWidget({
    super.key,
    required this.payment,
    required this.onTap,
  });

  static Color _getStatusColor(BuildContext context, String status) {
    final key = status.toLowerCase();
    return _statusColorCache.putIfAbsent(key, () {
      switch (key) {
        case 'completed':
          return AppColors.success;
        case 'pending':
          return AppColors.warning;
        case 'partially':
          return AppColors.accent;
        case 'failed':
        case 'cancelled':
          return AppColors.error;
        case 'refunded':
          return context.appThemeColors.textTertiary;
        default:
          return context.appThemeColors.textSecondary;
      }
    });
  }

  static String _formatStatus(String status) {
    if (status.isEmpty) return status;
    return status[0].toUpperCase() + status.substring(1);
  }

  static String _formatCurrencyNumeric(double amount) {
    final cacheKey = (amount * 100).round();
    return _currencyFormatCache.putIfAbsent(cacheKey, () {
      return amount
          .toStringAsFixed(2)
          .replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
          );
    });
  }

  static String _formatDate(DateTime date) {
    final cacheKey = date.millisecondsSinceEpoch ~/ 86400000; // Cache by day
    return _dateFormatCache.putIfAbsent(cacheKey, () {
      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      return '${months[date.month - 1]} ${date.day.toString().padLeft(2, '0')}, ${date.year}';
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final c = context.appThemeColors;
    final statusColor = _getStatusColor(context, payment.status);
    final formattedStatus = _formatStatus(payment.status);
    final formattedAmountDue = '${loc.sar} ${_formatCurrencyNumeric(payment.amountDue)}';
    final formattedTotalPaid = payment.totalPaid > 0
        ? '${loc.sar} ${_formatCurrencyNumeric(payment.totalPaid)}'
        : null;
    final formattedAmountRemaining = payment.amountRemaining > 0
        ? '${loc.sar} ${_formatCurrencyNumeric(payment.amountRemaining)}'
        : null;
    final formattedDate = _formatDate(payment.invoiceDueDate);
    final progressValue = payment.amountDue > 0
        ? payment.totalPaid / payment.amountDue
        : 0.0;

    return RepaintBoundary(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.only(bottom: 16.h),
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: c.border.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row with reference and status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          loc.ref,
                          style: TextStyle(
                            color: c.textTertiary,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          payment.invoiceReference,
                          style: TextStyle(
                            color: c.textPrimary,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: statusColor, width: 1),
                    ),
                    child: Text(
                      formattedStatus,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              // Client name
              Row(
                children: [
                  Icon(
                    Icons.person_outline,
                    size: 16.sp,
                    color: c.textSecondary,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      payment.clientName,
                      style: TextStyle(
                        color: c.textPrimary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              // Amount due
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                    Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        loc.amountDue,
                        style: TextStyle(
                          color: c.textTertiary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        formattedAmountDue,
                        style: TextStyle(
                          color: c.textPrimary,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  if (formattedTotalPaid != null)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          loc.paidLabel,
                          style: TextStyle(
                            color: c.textTertiary,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          formattedTotalPaid,
                          style: TextStyle(
                            color: AppColors.success,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              if (payment.amountRemaining > 0) ...[
                SizedBox(height: 12.h),
                // Progress indicator
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          loc.remaining,
                          style: TextStyle(
                            color: c.textTertiary,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          formattedAmountRemaining!,
                          style: TextStyle(
                            color: AppColors.warning,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4.r),
                      child: LinearProgressIndicator(
                        value: progressValue,
                        backgroundColor: c.surfaceVariant,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.success,
                        ),
                        minHeight: 6.h,
                      ),
                    ),
                  ],
                ),
              ],
              SizedBox(height: 12.h),
              // Due date
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 14.sp,
                    color: c.textTertiary,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    '${loc.due}: $formattedDate',
                    style: TextStyle(
                      color: c.textTertiary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
