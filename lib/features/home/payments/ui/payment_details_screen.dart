import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/localization/localization_service.dart';
import '../../../../core/shared/widgets/animated_list_item.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../models/payment_model.dart';
import '../cubit/payment_details_cubit.dart';
import '../cubit/payment_details_state.dart';
import 'widgets/payment_details_shimmer_widget.dart';
import 'add_payment_transaction_screen.dart';

final _detailsStatusColorCache = <String, Color>{};
final _detailsDateFormatCache = <int, String>{};
final _detailsCurrencyFormatCache = <int, String>{};

class PaymentDetailsScreen extends StatelessWidget {
  final int paymentId;

  const PaymentDetailsScreen({super.key, required this.paymentId});

  static String _formatCurrencyNumeric(double amount) {
    final cacheKey = (amount * 100).round();
    return _detailsCurrencyFormatCache.putIfAbsent(cacheKey, () {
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
    return _detailsDateFormatCache.putIfAbsent(cacheKey, () {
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

  static Color _getStatusColor(BuildContext context, String status) {
    final key = status.toLowerCase();
    return _detailsStatusColorCache.putIfAbsent(key, () {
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
    final localizationService = di.sl<LocalizationService>();

    return ListenableBuilder(
      listenable: localizationService,
      builder: (context, _) {
        final currentLocalizations = AppLocalizations(
          localizationService.currentLanguage,
        );

        return LocalizationProvider(
          service: localizationService,
          localizations: currentLocalizations,
          child: BlocProvider(
            create: (context) => di.sl<PaymentDetailsCubit>()
              ..getPaymentDetails(
                paymentId: paymentId,
                lang: localizationService.currentLanguageCode,
              ),
            child: Builder(
              builder: (context) {
                final loc = LocalizationProvider.localizationsOf(context);
                final c = context.appThemeColors;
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
                  body: BlocConsumer<PaymentDetailsCubit, PaymentDetailsState>(
                    listener: (context, state) {
                      final loc = LocalizationProvider.localizationsOf(context);
                      if (state is PaymentStatusUpdated) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(loc.paymentStatusUpdatedSuccessfully),
                            backgroundColor: AppColors.success,
                          ),
                        );
                        Navigator.of(context).pop(true);
                      } else if (state is PaymentStatusUpdateError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.message),
                            backgroundColor: AppColors.error,
                          ),
                        );
                      } else if (state is PaymentDetailsError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.message),
                            backgroundColor: AppColors.error,
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      final loc = LocalizationProvider.localizationsOf(context);
                      final c = context.appThemeColors;
                      if (state is PaymentDetailsLoading ||
                          state is PaymentStatusUpdating) {
                        return const PaymentDetailsShimmerWidget();
                      }

                      if (state is PaymentDetailsError) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.error_outline,
                                color: AppColors.error,
                                size: 48.sp,
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                state.message,
                                style: TextStyle(
                                  color: c.textSecondary,
                                  fontSize: 16.sp,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 16.h),
                              PrimaryButton(
                                title: loc.retry,
                                onPressed: () {
                                  final ls = di.sl<LocalizationService>();
                                  context
                                      .read<PaymentDetailsCubit>()
                                      .getPaymentDetails(
                                        paymentId: paymentId,
                                        lang: ls.currentLanguageCode,
                                      );
                                },
                                backgroundColor: AppColors.secondary,
                                foregroundColor: c.textPrimary,
                              ),
                            ],
                          ),
                        );
                      }

                      if (state is PaymentDetailsSuccess ||
                          state is PaymentStatusUpdated) {
                        final payment = state is PaymentDetailsSuccess
                            ? state.payment
                            : (state as PaymentStatusUpdated).payment;

                        final formattedInvoiceDueDate = _formatDate(
                          payment.invoiceDueDate,
                        );
                        final formattedAmountDue =
                            '${loc.sar} ${_formatCurrencyNumeric(payment.amountDue)}';
                        final formattedTotalPaid =
                            '${loc.sar} ${_formatCurrencyNumeric(payment.totalPaid)}';
                        final formattedAmountRemaining =
                            '${loc.sar} ${_formatCurrencyNumeric(payment.amountRemaining)}';

                        final formattedInvoiceIssueDate =
                            payment.invoice != null
                            ? _formatDate(payment.invoice!.issueDate)
                            : null;
                        final formattedInvoiceDueDate2 =
                            payment.invoice?.dueDate != null
                            ? _formatDate(payment.invoice!.dueDate!)
                            : null;
                        final formattedInvoiceTotalAmount =
                            payment.invoice != null
                            ? '${loc.sar} ${_formatCurrencyNumeric(payment.invoice!.totalAmount)}'
                            : null;

                        return SingleChildScrollView(
                          padding: EdgeInsets.all(16.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildStatusCard(context, loc, payment),
                              SizedBox(height: 16.h),
                              _buildSection(context, loc.paymentInformation, [
                                _buildInfoRow(
                                  context,
                                  loc.invoiceReference,
                                  payment.invoiceReference,
                                ),
                                _buildInfoRow(
                                  context,
                                  loc.clientName,
                                  payment.clientName,
                                ),
                                _buildInfoRow(
                                  context,
                                  loc.issueDateLabel,
                                  formattedInvoiceDueDate,
                                ),
                                _buildInfoRow(
                                  context,
                                  loc.amountDue,
                                  formattedAmountDue,
                                ),
                                _buildInfoRow(
                                  context,
                                  loc.totalPaid,
                                  formattedTotalPaid,
                                ),
                                _buildInfoRow(
                                  context,
                                  loc.amountRemaining,
                                  formattedAmountRemaining,
                                ),
                              ]),
                              SizedBox(height: 16.h),
                              if (payment.invoice != null &&
                                  formattedInvoiceTotalAmount != null)
                                _buildSection(context, loc.invoiceInformation, [
                                  _buildInfoRow(
                                    context,
                                    loc.reference,
                                    payment.invoice!.reference,
                                  ),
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
                                      loc.issueDateLabel,
                                      formattedInvoiceDueDate2,
                                    ),
                                  _buildInfoRow(
                                    context,
                                    loc.totalAmount,
                                    formattedInvoiceTotalAmount,
                                  ),
                                  _buildInfoRow(
                                    context,
                                    loc.pending,
                                    payment.invoice!.status,
                                  ),
                                  _buildInfoRow(
                                    context,
                                    loc.type,
                                    payment.invoice!.type,
                                  ),
                                ]),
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
                                    if (payment.client!.companyLegalNameEn !=
                                        null)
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
                              SizedBox(height: 16.h),
                              _buildTransactionsSection(
                                context,
                                loc,
                                payment,
                              ),
                            ],
                          ),
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusCard(
    BuildContext context,
    AppLocalizations loc,
    PaymentModel payment,
  ) {
    final c = context.appThemeColors;
    final statusColor = _getStatusColor(context, payment.status);
    final formattedStatus = _formatStatus(payment.status);

    return RepaintBoundary(
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: c.border.withValues(alpha: 0.3), width: 1),
        ),
        child: Column(
          children: [
            Row(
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
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                title: loc.updateStatus,
                onPressed: () => _showStatusUpdateDialog(context, payment),
                leadingIcon: Icons.edit,
                backgroundColor: AppColors.secondary,
                foregroundColor: c.textPrimary,
                height: 48.h,
              ),
            ),
          ],
        ),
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
        border: Border.all(color: c.border.withValues(alpha: 0.3), width: 1),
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

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    final c = context.appThemeColors;
    return RepaintBoundary(
      child: Padding(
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
      ),
    );
  }

  Widget _buildTransactionsSection(
    BuildContext context,
    AppLocalizations loc,
    PaymentModel payment,
  ) {
    final c = context.appThemeColors;
    final transactions = payment.transactions;
    return _buildSection(
      context,
      loc.transactions,
      [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              loc.transactions,
              style: TextStyle(
                color: c.textPrimary,
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            PrimaryButton(
              title: loc.add,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: context.read<PaymentDetailsCubit>(),
                      child: AddPaymentTransactionScreen(
                        payment: payment,
                      ),
                    ),
                  ),
                );
              },
              leadingIcon: Icons.add,
              height: 44.h,
            ),
          ],
        ),
        SizedBox(height: 16.h),
        ...transactions.asMap().entries.map((entry) {
          final index = entry.key;
          final transaction = entry.value;
          final formattedAmount =
              '${loc.sar} ${_formatCurrencyNumeric(transaction.amountPaid)}';
          final formattedDate = transaction.paymentDate != null
              ? _formatDate(transaction.paymentDate!)
              : null;

          return RepaintBoundary(
            key: ValueKey('transaction_${transaction.id}_$index'),
            child: AnimatedListItem(
              index: index,
              child: Container(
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
                        Row(
                          children: [
                            Text(
                              formattedAmount,
                              style: TextStyle(
                                color: AppColors.success,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            IconButton(
                              icon: Icon(
                                Icons.delete_outline,
                                size: 20.sp,
                                color: AppColors.error,
                              ),
                              tooltip: loc.deleteTransaction,
                              onPressed: () => _confirmDeleteTransaction(
                                context,
                                payment,
                                transaction,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    if (formattedDate != null) ...[
                      SizedBox(height: 8.h),
                      Text(
                        '${loc.date}: $formattedDate',
                        style:
                            TextStyle(color: c.textTertiary, fontSize: 12.sp),
                      ),
                    ],
                    if (transaction.notes != null) ...[
                      SizedBox(height: 8.h),
                      Text(
                        transaction.notes!,
                        style:
                            TextStyle(color: c.textSecondary, fontSize: 12.sp),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  void _confirmDeleteTransaction(
    BuildContext context,
    PaymentModel payment,
    PaymentTransactionModel transaction,
  ) {
    final loc = LocalizationProvider.localizationsOf(context);
    final c = context.appThemeColors;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: c.surface,
          title: Text(
            loc.deleteTransaction,
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            loc.deleteTransactionConfirmation,
            style: TextStyle(
              color: c.textSecondary,
              fontSize: 14.sp,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                loc.cancel,
                style: TextStyle(color: c.textSecondary),
              ),
            ),
            PrimaryButton(
              title: loc.delete,
              onPressed: () {
                Navigator.of(dialogContext).pop();
                final ls = di.sl<LocalizationService>();
                context.read<PaymentDetailsCubit>().deletePaymentTransaction(
                      transactionId: transaction.id,
                      paymentId: payment.id,
                      lang: ls.currentLanguageCode,
                    );
              },
              backgroundColor: AppColors.error,
            ),
          ],
        );
      },
    );
  }

  void _showStatusUpdateDialog(BuildContext context, PaymentModel payment) {
    final loc = LocalizationProvider.localizationsOf(context);
    final c = context.appThemeColors;
    String selectedStatus = payment.status;
    final validStatuses = const [
      'pending',
      'partially',
      'completed',
      'failed',
      'cancelled',
      'refunded',
    ];

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: c.surface,
        title: Text(
          loc.updatePaymentStatus,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: StatefulBuilder(
          builder: (ctx, setState) => SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: validStatuses.length,
              itemBuilder: (_, index) {
                final status = validStatuses[index];
                return RadioListTile<String>(
                  title: Text(
                    _formatStatus(status),
                    style: TextStyle(color: c.textPrimary, fontSize: 14.sp),
                  ),
                  value: status,
                  groupValue: selectedStatus,
                  onChanged: (value) {
                    setState(() {
                      selectedStatus = value!;
                    });
                  },
                  activeColor: AppColors.secondary,
                );
              },
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(loc.cancel, style: TextStyle(color: c.textSecondary)),
          ),
          PrimaryButton(
            title: loc.update,
            onPressed: () {
              Navigator.of(dialogContext).pop();
              if (selectedStatus != payment.status) {
                final ls = di.sl<LocalizationService>();
                context.read<PaymentDetailsCubit>().updatePaymentStatus(
                  paymentId: payment.id,
                  status: selectedStatus,
                  lang: ls.currentLanguageCode,
                );
              }
            },
            backgroundColor: AppColors.secondary,
            foregroundColor: c.textPrimary,
          ),
        ],
      ),
    );
  }
}
