import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../models/invoice_details_model.dart';
import '../models/invoice_model.dart';
import '../cubit/invoice_details_cubit.dart';
import 'edit_invoice_screen.dart';

class InvoiceDetailsScreen extends StatelessWidget {
  final int invoiceId;

  const InvoiceDetailsScreen({super.key, required this.invoiceId});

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
    return '${loc.sar} ${amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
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
    return BlocProvider(
      create: (context) =>
          di.sl<InvoiceDetailsCubit>()..getInvoiceDetails(invoiceId),
      child: Scaffold(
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
          actions: [
            BlocBuilder<InvoiceDetailsCubit, InvoiceDetailsState>(
              builder: (context, state) {
                if (state is InvoiceDetailsSuccess) {
                  return Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.edit,
                          color: context.appThemeColors.textPrimary,
                        ),
                        onPressed: () =>
                            _showEditDialog(context, state.invoice),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: AppColors.error),
                        onPressed: () =>
                            _showDeleteConfirmation(context, invoiceId),
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
        body: BlocListener<InvoiceDetailsCubit, InvoiceDetailsState>(
          listener: (context, state) {
            final loc = LocalizationProvider.localizationsOf(context);
            if (state is InvoiceDetailsUpdateSuccess) {
            } else if (state is InvoiceDetailsUpdateError) {
              print(state.message);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            } else if (state is InvoiceDetailsDeleteSuccess) {
              Navigator.of(context).pop(true);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(loc.invoiceDeletedSuccessfully),
                  backgroundColor: AppColors.success,
                ),
              );
            } else if (state is InvoiceDetailsDeleteError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          },
          child: BlocBuilder<InvoiceDetailsCubit, InvoiceDetailsState>(
            builder: (context, state) {
              if (state is InvoiceDetailsLoading) {
                return Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                );
              } else if (state is InvoiceDetailsError) {
                print(state.message);
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64.sp,
                        color: AppColors.error,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        state.message,
                        style: TextStyle(
                          color: context.appThemeColors.textSecondary,
                          fontSize: 16.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 24.h),
                      PrimaryButton(
                        title: loc.retry,
                        onPressed: () {
                          context.read<InvoiceDetailsCubit>().getInvoiceDetails(
                            invoiceId,
                          );
                        },
                      ),
                    ],
                  ),
                );
              } else if (state is InvoiceDetailsSuccess) {
                return _buildInvoiceDetails(context, state.invoice);
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInvoiceDetails(
    BuildContext context,
    InvoiceDetailsModel invoice,
  ) {
    final loc = LocalizationProvider.localizationsOf(context);
    final statusColor = _getStatusColor(context, invoice.status);
    final statusText = _getStatusText(loc, invoice.status);

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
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
          SizedBox(height: 24.h),
          // Product Items
          if (invoice.productItems.isNotEmpty) ...[
            Text(
              loc.productItems,
              style: TextStyle(
                color: context.appThemeColors.textPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 12.h),
            ...invoice.productItems.map(
              (item) => Container(
                margin: EdgeInsets.only(bottom: 12.h),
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
                    Text(
                      item.productNameEn,
                      style: TextStyle(
                        color: context.appThemeColors.textPrimary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (item.description != null) ...[
                      SizedBox(height: 4.h),
                      Text(
                        item.description!,
                        style: TextStyle(
                          color: context.appThemeColors.textSecondary,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${loc.qty}: ${item.quantity}',
                          style: TextStyle(
                            color: context.appThemeColors.textSecondary,
                            fontSize: 14.sp,
                          ),
                        ),
                        Text(
                          '${loc.unitPrice}: ${_formatCurrency(loc, item.unitPrice)}',
                          style: TextStyle(
                            color: context.appThemeColors.textSecondary,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                    if (item.discount > 0) ...[
                      SizedBox(height: 4.h),
                      Text(
                        '${loc.discount}: ${_formatCurrency(loc, item.discount)} (${item.discountType})',
                        style: TextStyle(
                          color: context.appThemeColors.textSecondary,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                    if (item.taxPercentage > 0) ...[
                      SizedBox(height: 4.h),
                      Text(
                        '${loc.tax} (${item.taxPercentage}%): ${_formatCurrency(loc, item.taxValue)}',
                        style: TextStyle(
                          color: context.appThemeColors.textSecondary,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                    SizedBox(height: 12.h),
                    Divider(
                      color: context.appThemeColors.border.withOpacity(0.3),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          loc.total,
                          style: TextStyle(
                            color: context.appThemeColors.textPrimary,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          _formatCurrency(loc, item.total),
                          style: TextStyle(
                            color: context.appThemeColors.textPrimary,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24.h),
          ],
          // Terms & Conditions
          if (invoice.termsConditions != null) ...[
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
            SizedBox(height: 24.h),
          ],
          // History
          if (invoice.histories.isNotEmpty) ...[
            Text(
              loc.history,
              style: TextStyle(
                color: context.appThemeColors.textPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 12.h),
            ...invoice.histories.reversed.map(
              (history) => Container(
                margin: EdgeInsets.only(bottom: 12.h),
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
                      children: [
                        Icon(
                          Icons.history,
                          size: 16.sp,
                          color: context.appThemeColors.textSecondary,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          history.actionType.toUpperCase(),
                          style: TextStyle(
                            color: context.appThemeColors.textPrimary,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          _formatDate(history.createdAt),
                          style: TextStyle(
                            color: context.appThemeColors.textTertiary,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                    if (history.notes != null && history.notes!.isNotEmpty) ...[
                      SizedBox(height: 8.h),
                      Text(
                        history.notes!,
                        style: TextStyle(
                          color: context.appThemeColors.textSecondary,
                          fontSize: 13.sp,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    final c = context.appThemeColors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100.w,
          child: Text(
            label,
            style: TextStyle(color: c.textSecondary, fontSize: 14.sp),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  void _showEditDialog(
    BuildContext context,
    InvoiceDetailsModel invoice,
  ) async {
    final cubit = context.read<InvoiceDetailsCubit>();
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => BlocProvider.value(
          value: cubit,
          child: EditInvoiceScreen(invoiceId: invoice.id),
        ),
      ),
    );
    if (result == true) {
      Navigator.of(context).pop(true);
    }
  }

  void _showDeleteConfirmation(BuildContext context, int invoiceId) {
    final loc = LocalizationProvider.localizationsOf(context);
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return BlocProvider.value(
          value: context.read<InvoiceDetailsCubit>(),
          child: BlocListener<InvoiceDetailsCubit, InvoiceDetailsState>(
            listener: (context, state) {
              if (state is InvoiceDetailsDeleteSuccess) {
                Navigator.of(dialogContext).pop();
              }
            },
            child: AlertDialog(
              backgroundColor: context.appThemeColors.surface,
              title: Text(
                loc.deleteInvoice,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              content: Text(
                loc.deleteInvoiceConfirmation,
                style: TextStyle(
                  color: context.appThemeColors.textSecondary,
                  fontSize: 14.sp,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(
                    loc.cancel,
                    style: TextStyle(
                      color: context.appThemeColors.textSecondary,
                    ),
                  ),
                ),
                BlocBuilder<InvoiceDetailsCubit, InvoiceDetailsState>(
                  builder: (context, state) {
                    final isLoading = state is InvoiceDetailsDeleting;
                    return TextButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              context.read<InvoiceDetailsCubit>().deleteInvoice(
                                invoiceId: invoiceId,
                              );
                            },
                      child: isLoading
                          ? SizedBox(
                              width: 16.w,
                              height: 16.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.error,
                                ),
                              ),
                            )
                          : Text(
                              loc.delete,
                              style: TextStyle(color: AppColors.error),
                            ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
