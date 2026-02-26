import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../models/payment_model.dart';

final _archiveDetailsStatusColorCache = <String, Color>{};
final _archiveDetailsDateFormatCache = <int, String>{};
final _archiveDetailsCurrencyFormatCache = <int, String>{};

/// Read-only details screen for an archived payment. Uses data from the list response only (no API call).
class ArchivePaymentDetailsScreen extends StatelessWidget {
  final PaymentModel payment;

  const ArchivePaymentDetailsScreen({super.key, required this.payment});

  static String _formatCurrencyNumeric(double amount) {
    final cacheKey = (amount * 100).round();
    return _archiveDetailsCurrencyFormatCache.putIfAbsent(cacheKey, () {
      return amount
          .toStringAsFixed(2)
          .replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
          );
    });
  }

  static String _formatDate(DateTime date) {
    final cacheKey = date.millisecondsSinceEpoch ~/ 86400000;
    return _archiveDetailsDateFormatCache.putIfAbsent(cacheKey, () {
      const months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      return '${months[date.month - 1]} ${date.day.toString().padLeft(2, '0')}, ${date.year}';
    });
  }

  static Color _getStatusColor(BuildContext context, String status) {
    final key = status.toLowerCase();
    return _archiveDetailsStatusColorCache.putIfAbsent(key, () {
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

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final c = context.appThemeColors;

    final formattedInvoiceDueDate = _formatDate(payment.invoiceDueDate);
    final formattedAmountDue =
        '${loc.sar} ${_formatCurrencyNumeric(payment.amountDue)}';
    final formattedTotalPaid =
        '${loc.sar} ${_formatCurrencyNumeric(payment.totalPaid)}';
    final formattedAmountRemaining =
        '${loc.sar} ${_formatCurrencyNumeric(payment.amountRemaining)}';

    final formattedInvoiceIssueDate = payment.invoice != null
        ? _formatDate(payment.invoice!.issueDate)
        : null;
    final formattedInvoiceDueDate2 = payment.invoice?.dueDate != null
        ? _formatDate(payment.invoice!.dueDate!)
        : null;
    final formattedInvoiceTotalAmount = payment.invoice != null
        ? '${loc.sar} ${_formatCurrencyNumeric(payment.invoice!.totalAmount)}'
        : null;

    return Scaffold(
      backgroundColor: c.background,
      appBar: AppBar(
        backgroundColor: c.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: c.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          loc.paymentDetails,
          style: TextStyle(
            color: c.textPrimary,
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
            _buildStatusCard(context, loc),
            SizedBox(height: 16.h),
            _buildSection(context, loc.paymentInformation, [
              _buildInfoRow(context, loc.invoiceReference, payment.invoiceReference),
              _buildInfoRow(context, loc.clientName, payment.clientName),
              _buildInfoRow(context, loc.issueDateLabel, formattedInvoiceDueDate),
              _buildInfoRow(context, loc.amountDue, formattedAmountDue),
              _buildInfoRow(context, loc.totalPaid, formattedTotalPaid),
              _buildInfoRow(context, loc.amountRemaining, formattedAmountRemaining),
            ]),
            SizedBox(height: 16.h),
            if (payment.invoice != null && formattedInvoiceTotalAmount != null)
              _buildSection(context, loc.invoiceInformation, [
                _buildInfoRow(context, loc.reference, payment.invoice!.reference),
                if (payment.invoice!.description != null)
                  _buildInfoRow(
                    context,
                    loc.invoiceDescription,
                    payment.invoice!.description!,
                  ),
                if (formattedInvoiceIssueDate != null)
                  _buildInfoRow(
                    context,
                    loc.issueDateLabel,
                    formattedInvoiceIssueDate,
                  ),
                if (formattedInvoiceDueDate2 != null)
                  _buildInfoRow(
                    context,
                    loc.dueDate,
                    formattedInvoiceDueDate2,
                  ),
                _buildInfoRow(
                  context,
                  loc.totalAmount,
                  formattedInvoiceTotalAmount,
                ),
                _buildInfoRow(
                  context,
                  loc.status,
                  _formatStatus(payment.invoice!.status),
                ),
                _buildInfoRow(
                  context,
                  loc.type,
                  _formatStatus(payment.invoice!.type),
                ),
              ]),
            if (payment.invoice != null && formattedInvoiceTotalAmount != null)
              SizedBox(height: 16.h),
            if (payment.client != null)
              _buildSection(
                context,
                loc.clientInformationLabel,
                [
                  _buildInfoRow(
                    context,
                    loc.name,
                    payment.client!.clientName,
                  ),
                  if (payment.client!.companyLegalNameEn != null)
                    _buildInfoRow(
                      context,
                      loc.legalNameEn,
                      payment.client!.companyLegalNameEn!,
                    ),
                  if (payment.client!.taxNumber != null)
                    _buildInfoRow(
                      context,
                      loc.taxNumber,
                      payment.client!.taxNumber!,
                    ),
                  if (payment.client!.streetAddress1 != null)
                    _buildInfoRow(
                      context,
                      loc.address,
                      payment.client!.streetAddress1!,
                    ),
                ],
              ),
            if (payment.client != null) SizedBox(height: 16.h),
            if (payment.transactions.isNotEmpty)
              _buildTransactionsSection(context, loc, payment.transactions),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context, dynamic loc) {
    final c = context.appThemeColors;
    final statusColor = _getStatusColor(context, payment.status);
    final formattedStatus = _formatStatus(payment.status);

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: c.border.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            loc.paymentStatus,
            style: TextStyle(
              color: c.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: statusColor, width: 1),
            ),
            child: Text(
              formattedStatus,
              style: TextStyle(
                color: statusColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    String title,
    List<Widget> children,
  ) {
    final c = context.appThemeColors;
    return Container(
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
          Text(
            title,
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 16.h),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value,
  ) {
    final c = context.appThemeColors;
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                color: c.textTertiary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                color: c.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionsSection(
    BuildContext context,
    dynamic loc,
    List<PaymentTransactionModel> transactions,
  ) {
    final c = context.appThemeColors;
    return _buildSection(
      context,
      loc.transactions,
      transactions.asMap().entries.map((entry) {
        final index = entry.key;
        final transaction = entry.value;
        final formattedAmount =
            '${loc.sar} ${_formatCurrencyNumeric(transaction.amountPaid)}';
        final formattedDate = transaction.paymentDate != null
            ? _formatDate(transaction.paymentDate!)
            : null;

        return Container(
          key: ValueKey('archive_txn_${transaction.id}_$index'),
          margin: EdgeInsets.only(bottom: 12.h),
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: c.surfaceVariant,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: c.border.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    transaction.paymentMethod.toUpperCase(),
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    formattedAmount,
                    style: TextStyle(
                      color: AppColors.success,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              if (formattedDate != null) ...[
                SizedBox(height: 8.h),
                Text(
                  '${loc.date}: $formattedDate',
                  style: TextStyle(
                    color: c.textTertiary,
                    fontSize: 12.sp,
                  ),
                ),
              ],
              if (transaction.notes != null) ...[
                SizedBox(height: 8.h),
                Text(
                  transaction.notes!,
                  style: TextStyle(
                    color: c.textSecondary,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ],
          ),
        );
      }).toList(),
    );
  }
}
