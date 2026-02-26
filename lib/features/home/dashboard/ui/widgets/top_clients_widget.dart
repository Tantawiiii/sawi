import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/app_localizations.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../../models/client_model.dart';

class TopClientsWidget extends StatelessWidget {
  final List<ClientModel> clients;

  const TopClientsWidget({super.key, required this.clients});

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.topClientsByOutstandingBalance,
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 16.h),
        ...clients.map(
          (client) => Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: _ClientCardWidget(loc: loc, client: client),
          ),
        ),
      ],
    );
  }
}

class _ClientCardWidget extends StatelessWidget {
  final AppLocalizations loc;
  final ClientModel client;

  const _ClientCardWidget({required this.loc, required this.client});

  Color _getStatusColor() {
    switch (client.status) {
      case ClientPaymentStatus.overdue:
        return AppColors.error;
      case ClientPaymentStatus.pending:
        return AppColors.warning;
      case ClientPaymentStatus.paid:
        return AppColors.success;
    }
  }

  String _getStatusText() {
    switch (client.status) {
      case ClientPaymentStatus.overdue:
        return loc.overdue;
      case ClientPaymentStatus.pending:
        return loc.pending.toUpperCase();
      case ClientPaymentStatus.paid:
        return loc.paid.toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();
    final statusText = _getStatusText();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.appThemeColors.border.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            client.companyName,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            '${loc.sar} ${client.amount.toStringAsFixed(0)}',
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              statusText,
              style: TextStyle(
                color: context.appThemeColors.textPrimary,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
