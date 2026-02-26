import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../models/invoice_model.dart';

class ArchiveInvoiceDetailsScreen extends StatelessWidget {
  final InvoiceModel invoice;

  const ArchiveInvoiceDetailsScreen({super.key, required this.invoice});

  String _formatDate(DateTime date) {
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
  }

  String _formatCurrency(dynamic loc, double amount) {
    return '${loc.sar} ${amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\\d{1,3})(?=(\\d{3})+(?!\\d))'), (Match m) => '${m[1]},')}';
  }

  Color _getStatusColor(BuildContext context, InvoiceStatus status) {
    switch (status) {
      case InvoiceStatus.paid:
        return AppColors.success;
      case InvoiceStatus.pending:
        return AppColors.warning;
      case InvoiceStatus.draft:
        return context.appThemeColors.textSecondary;
      case InvoiceStatus.cancelled:
        return AppColors.error;
    }
  }

  String _getStatusText(dynamic loc, InvoiceStatus status) {
    switch (status) {
      case InvoiceStatus.paid:
        return loc.paidStatus;
      case InvoiceStatus.pending:
        return loc.pendingStatus;
      case InvoiceStatus.draft:
        return loc.draftStatus;
      case InvoiceStatus.cancelled:
        return loc.cancelledStatus;
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final statusColor = _getStatusColor(context, invoice.status);
    final statusText = _getStatusText(loc, invoice.status);

    return Scaffold(
      backgroundColor: context.appThemeColors.background,
      appBar: AppBar(
        backgroundColor: context.appThemeColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: context.appThemeColors.textPrimary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          loc.invoiceDetails,
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: context.appThemeColors.surface,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: context.appThemeColors.border.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          invoice.reference,
                          style: TextStyle(
                            color: context.appThemeColors.textPrimary,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: statusColor.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          statusText,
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
                  _buildInfoRow(context, loc.client, invoice.client),
                  if (invoice.description != null) ...[
                    SizedBox(height: 8.h),
                    _buildInfoRow(context, loc.description, invoice.description!),
                  ],
                  SizedBox(height: 8.h),
                  _buildInfoRow(
                    context,
                    loc.issueDate,
                    _formatDate(invoice.issueDate),
                  ),
                  if (invoice.dueDate != null) ...[
                    SizedBox(height: 8.h),
                    _buildInfoRow(
                      context,
                      loc.dueDate,
                      _formatDate(invoice.dueDate!),
                    ),
                  ],
                  SizedBox(height: 16.h),
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: context.appThemeColors.surfaceVariant,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          loc.totalAmount,
                          style: TextStyle(
                            color: context.appThemeColors.textSecondary,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          _formatCurrency(loc, invoice.totalAmount),
                          style: TextStyle(
                            color: context.appThemeColors.textPrimary,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (invoice.termsConditions != null) ...[
              SizedBox(height: 24.h),
              Text(
                loc.termsAndConditions,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: context.appThemeColors.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: context.appThemeColors.border.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  invoice.termsConditions!,
                  style: TextStyle(
                    color: context.appThemeColors.textSecondary,
                    fontSize: 14.sp,
                    height: 1.5,
                  ),
                ),
              ),
            ],
            if (invoice.notes != null) ...[
              SizedBox(height: 24.h),
              Text(
                loc.notes,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: context.appThemeColors.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: context.appThemeColors.border.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  invoice.notes!,
                  style: TextStyle(
                    color: context.appThemeColors.textSecondary,
                    fontSize: 14.sp,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    final colors = context.appThemeColors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100.w,
          child: Text(
            label,
            style: TextStyle(
              color: colors.textSecondary,
              fontSize: 14.sp,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              color: colors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

