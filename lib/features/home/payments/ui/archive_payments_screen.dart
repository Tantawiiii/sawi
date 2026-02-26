import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../../../core/localization/localization_service.dart';
import '../../invoices/models/invoices_list_response_model.dart';
import '../cubit/archive_payments_cubit.dart';
import '../models/payment_model.dart';
import '../repository/payments_repository.dart';
import 'archive_payment_details_screen.dart';
import 'widgets/pagination_widget.dart';
import 'widgets/payment_card_widget.dart';

class ArchivePaymentsScreen extends StatefulWidget {
  const ArchivePaymentsScreen({super.key});

  @override
  State<ArchivePaymentsScreen> createState() => _ArchivePaymentsScreenState();
}

class _ArchivePaymentsScreenState extends State<ArchivePaymentsScreen> {
  int _currentPage = 1;
  int _perPage = 10;

  void _loadArchivePayments(BuildContext context) {
    final localizationService = di.sl<LocalizationService>();
    context.read<ArchivePaymentsCubit>().getArchivePayments(
          lang: localizationService.currentLanguageCode,
          page: _currentPage,
          perPage: _perPage,
        );
  }

  void _handlePageSizeChanged(BuildContext listContext, int size) {
    setState(() {
      _perPage = size;
      _currentPage = 1;
    });
    _loadArchivePayments(listContext);
  }

  void _handlePageChanged(
    BuildContext listContext,
    PaginationModel pagination,
    int page,
  ) {
    if (page == pagination.currentPage) return;
    setState(() {
      _currentPage = page;
    });
    _loadArchivePayments(listContext);
  }

  /// [listContext] must be the BlocBuilder's context so that after pop we can read the cubit.
  void _navigateToArchivePaymentDetails(
    BuildContext listContext,
    PaymentModel payment,
  ) async {
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ArchivePaymentDetailsScreen(payment: payment),
      ),
    );
    if (mounted) _loadArchivePayments(listContext);
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final c = context.appThemeColors;

    return BlocProvider(
      create: (context) => ArchivePaymentsCubit(
        repository: di.sl<PaymentsRepository>(),
      )..getArchivePayments(
          lang: di.sl<LocalizationService>().currentLanguageCode,
          page: _currentPage,
          perPage: _perPage,
        ),
      child: Scaffold(
        backgroundColor: c.background,
        appBar: AppBar(
          backgroundColor: c.surface,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: c.textPrimary,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            loc.archivedPayments,
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(8.w),
            child: BlocBuilder<ArchivePaymentsCubit, ArchivePaymentsState>(
              builder: (context, state) {
                if (state is ArchivePaymentsLoading ||
                    state is ArchivePaymentsInitial) {
                  return Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is ArchivePaymentsError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 48.sp,
                          color: AppColors.error,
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
                            _loadArchivePayments(context);
                          },
                          backgroundColor: AppColors.secondary,
                          foregroundColor: c.textPrimary,
                        ),
                      ],
                    ),
                  );
                } else if (state is ArchivePaymentsSuccess) {
                  final payments = state.payments;
                  final pagination = state.pagination;

                  if (payments.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(24.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.archive_outlined,
                              size: 64.sp,
                              color: c.textTertiary,
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              loc.noArchivedPaymentsFound,
                              style: TextStyle(
                                color: c.textSecondary,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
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
                                loc.archivedPayments,
                                style: TextStyle(
                                  color: c.textPrimary,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                '${loc.total}: ${pagination.total}',
                                style: TextStyle(
                                  color: c.textSecondary,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),
                        ...payments.map(
                          (payment) => PaymentCardWidget(
                            key: ValueKey('archive_payment_${payment.id}'),
                            payment: payment,
                            onTap: () =>
                                _navigateToArchivePaymentDetails(
                                  context,
                                  payment,
                                ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        PaginationWidget(
                          currentPageSize: _perPage,
                          onPageSizeChanged: (size) =>
                              _handlePageSizeChanged(context, size),
                          pagination: pagination,
                          onPageChanged: (page) =>
                              _handlePageChanged(context, pagination, page),
                        ),
                      ],
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
  }
}
