import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/app_localizations.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../../cubit/payments_statistics_cubit.dart';

class PaymentsStatisticsSectionWidget extends StatelessWidget {
  const PaymentsStatisticsSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentsStatisticsCubit, PaymentsStatisticsState>(
      builder: (context, state) {
        if (state is PaymentsStatisticsLoading ||
            state is PaymentsStatisticsInitial) {
          return _buildShimmer(context);
        }

        if (state is PaymentsStatisticsError) {
          return _buildError(context, state.message);
        }

        if (state is PaymentsStatisticsSuccess) {
          final loc = LocalizationProvider.localizationsOf(context);
          final items = state.items;

          if (items.isEmpty) {
            return const SizedBox.shrink();
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                loc.paymentsStatus, // add key if missing
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 16.h),
              ...items.map((item) {
                final label = _mapStatusToLabel(item.status, loc);
                final iconData = _mapStatusToIcon(item.status);
                final iconColor = _mapStatusToColor(item.status, context);
                return _StatusCard(
                  icon: iconData,
                  iconColor: iconColor,
                  label: label,
                  paymentsCount: item.paymentsCount,
                  totalAmountDue: item.totalAmountDue,
                  totalAmountRemaining: item.totalAmountRemaining,
                );
              }).toList(),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  String _mapStatusToLabel(String status, AppLocalizations loc) {
    switch (status) {
      case 'pending':
        return loc.pendingStatus;
      case 'partially':
        return loc.partiallyStatus;
      case 'completed':
        return loc.paidStatus;
      case 'failed':
        return loc.failedStatus;
      case 'cancelled':
        return loc.cancelledStatus;
      case 'refunded':
        return loc.refundedStatus;
      default:
        return status;
    }
  }

  IconData _mapStatusToIcon(String status) {
    switch (status) {
      case 'pending':
        return Icons.access_time;
      case 'partially':
        return Icons.timelapse;
      case 'completed':
        return Icons.check_circle;
      case 'failed':
        return Icons.error_outline;
      case 'cancelled':
        return Icons.cancel_outlined;
      case 'refunded':
        return Icons.undo;
      default:
        return Icons.payment;
    }
  }

  Color _mapStatusToColor(String status, BuildContext context) {
    final c = context.appThemeColors;
    switch (status) {
      case 'pending':
        return const Color(0xFFF59E0B); // amber
      case 'partially':
        return const Color(0xFF0EA5E9); // sky
      case 'completed':
        return const Color(0xFF10B981); // green
      case 'failed':
        return const Color(0xFFEF4444); // red
      case 'cancelled':
        return const Color(0xFF9CA3AF); // gray
      case 'refunded':
        return const Color(0xFF6366F1); // indigo
      default:
        return c.textSecondary;
    }
  }

  Widget _buildShimmer(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 18.h,
          width: 120.w,
          decoration: BoxDecoration(
            color: context.appThemeColors.surfaceVariant,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        SizedBox(height: 12.h),
        ...List.generate(
          3,
          (_) => Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Container(
              height: 60.h,
              decoration: BoxDecoration(
                color: context.appThemeColors.surfaceVariant,
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildError(BuildContext context, String message) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.paymentsStatus,
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.red.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                message,
                style: TextStyle(color: Colors.red, fontSize: 14.sp),
              ),
              SizedBox(height: 8.h),
              TextButton(
                onPressed: () {
                  context.read<PaymentsStatisticsCubit>().getPaymentsStatistics(
                    forceRefresh: true,
                  );
                },
                child: Text(loc.retry),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final int paymentsCount;
  final double totalAmountDue;
  final double totalAmountRemaining;

  const _StatusCard({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.paymentsCount,
    required this.totalAmountDue,
    required this.totalAmountRemaining,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.appThemeColors;
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: c.border.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '$paymentsCount payments',
                  style: TextStyle(color: c.textSecondary, fontSize: 12.sp),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Due: $totalAmountDue',
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Remaining: $totalAmountRemaining',
                style: TextStyle(color: c.textSecondary, fontSize: 12.sp),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
