import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../../models/client_model.dart';

class ClientCardWidget extends StatelessWidget {
  final ClientModel client;
  final VoidCallback? onMenuTap;
  final VoidCallback? onTap;

  const ClientCardWidget({
    super.key,
    required this.client,
    this.onMenuTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final c = context.appThemeColors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20.w),
        margin: EdgeInsets.only(bottom: 16.h),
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
            Align(
              alignment: Alignment.topRight,
              child: _buildStatusBadge(c, loc),
            ),
            SizedBox(height: 16.h),
            _buildClientInfo(c),
            SizedBox(height: 20.h),
            _buildContactInfo(c, loc),
            SizedBox(height: 20.h),
            _buildTotalBalance(c, loc),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(dynamic c, dynamic loc) {
    final statusColor = _getStatusColor();
    final statusText = _getStatusText(loc);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: statusColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        statusText,
        style: TextStyle(
          color: c.textPrimary,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildClientInfo(dynamic c) {
    return Row(
      children: [
        _buildInitialsIcon(c),
        SizedBox(width: 16.w),
        Expanded(child: _buildClientNameAndId(c)),
      ],
    );
  }

  Widget _buildInitialsIcon(dynamic c) {
    return Container(
      width: 56.w,
      height: 56.h,
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Center(
        child: Text(
          client.initials,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildClientNameAndId(dynamic c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          client.companyName,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          client.clientId,
          style: TextStyle(
            color: c.textTertiary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildContactInfo(dynamic c, dynamic loc) {
    return Column(
      children: [
        _buildInfoRow(c, label: loc.email, value: client.email),
        SizedBox(height: 12.h),
        _buildInfoRow(c, label: loc.phone, value: client.phone),
        SizedBox(height: 12.h),
        _buildInfoRow(
          c,
          label: loc.latePayments,
          value: client.latePayments.toString(),
          valueColor: AppColors.error,
        ),
      ],
    );
  }

  Widget _buildTotalBalance(dynamic c, dynamic loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.totalBalance,
          style: TextStyle(
            color: c.textTertiary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          _formatBalance(loc, client.totalBalance),
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 24.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(dynamic c, {
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          child: Text(
            label,
            style: TextStyle(
              color: c.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(width: 8.w),
        Flexible(
          child: Text(
            value,
            style: TextStyle(
              color: valueColor ?? c.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.end,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Color _getStatusColor() {
    switch (client.status) {
      case ClientStatus.pending:
        return AppColors.warning;
      case ClientStatus.paid:
        return AppColors.success;
    }
  }

  String _getStatusText(dynamic loc) {
    switch (client.status) {
      case ClientStatus.pending:
        return loc.pending.toUpperCase();
      case ClientStatus.paid:
        return loc.paid.toUpperCase();
    }
  }

  String _formatBalance(dynamic loc, double balance) {
    final formatted = balance
        .toStringAsFixed(2)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
    return '${loc.sar} $formatted';
  }
}
