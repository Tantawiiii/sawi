import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../core/constant/app_texts.dart';
import '../../../core/di/inject.dart' as di;
import '../../../core/localization/app_localizations.dart';
import '../../../core/localization/localization_provider.dart';
import '../../../core/localization/localization_service.dart';
import '../../../core/routing/app_routes.dart';
import 'cubit/payments_list_cubit.dart';
import 'cubit/payments_list_state.dart';
import 'cubit/payments_statistics_cubit.dart';
import 'ui/widgets/payment_card_widget.dart';
import 'ui/widgets/payment_card_shimmer_widget.dart';
import 'ui/widgets/payment_overview_widget.dart';
import 'ui/widgets/archive_payments_overview_card.dart';
import 'ui/widgets/payments_statistics_section_widget.dart';
import 'ui/widgets/pagination_widget.dart';
import 'ui/widgets/search_filter_widget.dart';
import '../../../core/shared/widgets/primary_button.dart';

class PaymentsScreen extends StatefulWidget {
  const PaymentsScreen({super.key});

  @override
  State<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends State<PaymentsScreen> {
  int _currentPage = 1;
  int _pageSize = 10;
  String? _invoiceReference;
  String? _clientSearch;
  String? _status;
  double? _minValue;
  double? _maxValue;
  DateTime? _dateFrom;
  DateTime? _dateTo;

  @override
  void initState() {
    super.initState();
    _loadPayments();
  }

  void _loadPayments({bool forceRefresh = false}) {
    final localizationService = di.sl<LocalizationService>();
    context.read<PaymentsListCubit>().getPayments(
      lang: localizationService.currentLanguageCode,
      page: _currentPage,
      perPage: _pageSize,
      invoiceReference: _invoiceReference,
      clientSearch: _clientSearch,
      status: _status,
      minValue: _minValue,
      maxValue: _maxValue,
      dateFrom: _dateFrom,
      dateTo: _dateTo,
      forceRefresh: forceRefresh,
    );
  }

  void _handleSearch(
    String referenceNumber,
    String clientName,
    String status,
    double? minValue,
    double? maxValue,
    DateTime? startDate,
    DateTime? endDate,
  ) {
    final loc = LocalizationProvider.localizationsOf(context);
    String? apiStatus;
    if (status != loc.allStatus) {
      apiStatus = _mapStatusToApi(status, loc);
    }
    setState(() {
      _invoiceReference = referenceNumber.isEmpty ? null : referenceNumber;
      _clientSearch = clientName.isEmpty ? null : clientName;
      _status = apiStatus;
      _minValue = minValue;
      _maxValue = maxValue;
      _dateFrom = startDate;
      _dateTo = endDate;
      _currentPage = 1;
    });
    _loadPayments(forceRefresh: true);
  }

  String? _mapStatusToApi(String displayStatus, AppLocalizations loc) {
    if (displayStatus == loc.pendingStatus) {
      return 'pending';
    } else if (displayStatus == loc.partiallyStatus) {
      return 'partially';
    } else if (displayStatus == loc.paidStatus) {
      return 'completed';
    } else if (displayStatus == loc.cancelledStatus) {
      return 'cancelled';
    }
    return null;
  }

  void _handleReset() {
    setState(() {
      _invoiceReference = null;
      _clientSearch = null;
      _status = null;
      _minValue = null;
      _maxValue = null;
      _dateFrom = null;
      _dateTo = null;
      _currentPage = 1;
    });
    _loadPayments(forceRefresh: true);
  }

  void _handlePageSizeChanged(int size) {
    setState(() {
      _pageSize = size;
      _currentPage = 1;
    });
    _loadPayments(forceRefresh: true);
  }

  void _handlePageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
    _loadPayments(forceRefresh: true);
  }

  void _navigateToPaymentDetails(int paymentId) async {
    await Navigator.pushNamed(
      context,
      AppRoutes.paymentDetails,
      arguments: paymentId,
    );
    _loadPayments(forceRefresh: true);
  }

  Future<void> _handleRefresh() async {
    final localizationService = di.sl<LocalizationService>();
    await context.read<PaymentsListCubit>().getPayments(
      lang: localizationService.currentLanguageCode,
      forceRefresh: true,
    );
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
            create: (_) => di.sl<PaymentsStatisticsCubit>()
              ..getPaymentsStatistics(
                lang: localizationService.currentLanguageCode,
              ),
            child: Scaffold(
              backgroundColor: context.appThemeColors.background,
              body: SafeArea(
                child: BlocConsumer<PaymentsListCubit, PaymentsListState>(
                listener: (context, state) {
                  if (state is PaymentsListError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: AppColors.error,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  if (state is PaymentsListLoading) {
                    return SingleChildScrollView(
                      padding: EdgeInsets.all(8.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PaymentOverviewWidget(
                            totalAmount: 0.0,
                            pendingInvoicesCount: 0,
                          ),
                          SizedBox(height: 12.h),
                          const ArchivePaymentsOverviewCard(),
                          SizedBox(height: 12.h),
                          const PaymentsStatisticsSectionWidget(),
                          SizedBox(height: 24.h),
                          SearchFilterWidget(
                            onSearch: _handleSearch,
                            onReset: _handleReset,
                          ),
                          SizedBox(height: 24.h),
                          ...List.generate(
                            5,
                            (index) => const PaymentCardShimmerWidget(),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is PaymentsListError) {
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
                              color: context.appThemeColors.textSecondary,
                              fontSize: 16.sp,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 16.h),
                          PrimaryButton(
                            title: currentLocalizations.retry,
                            onPressed: () => _loadPayments(forceRefresh: true),
                            backgroundColor: AppColors.secondary,
                            foregroundColor:
                                context.appThemeColors.textPrimary,
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is PaymentsListSuccess) {
                    final totalAmount = state.payments.fold(
                      0.0,
                      (sum, payment) => sum + payment.amountRemaining,
                    );

                    return RefreshIndicator(
                      onRefresh: _handleRefresh,
                      color: AppColors.primary,
                      backgroundColor: context.appThemeColors.surface,
                      child: CustomScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: [
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.all(8.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  PaymentOverviewWidget(
                                    totalAmount: totalAmount,
                                    pendingInvoicesCount: state.payments.length,
                                  ),
                                  SizedBox(height: 12.h),
                                  const ArchivePaymentsOverviewCard(),
                                  SizedBox(height: 12.h),
                                  const PaymentsStatisticsSectionWidget(),
                                  SizedBox(height: 24.h),
                                  SearchFilterWidget(
                                    onSearch: _handleSearch,
                                    onReset: _handleReset,
                                  ),
                                  SizedBox(height: 24.h),
                                ],
                              ),
                            ),
                          ),
                          if (state.payments.isEmpty)
                            SliverFillRemaining(
                              hasScrollBody: false,
                              child: Center(
                                child: Padding(
                                  padding: EdgeInsets.all(32.w),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.payment_outlined,
                                        color:
                                            context.appThemeColors.textTertiary,
                                        size: 64.sp,
                                      ),
                                      SizedBox(height: 16.h),
                                      Text(
                                        currentLocalizations.noPaymentsFound,
                                        style: TextStyle(
                                          color: context
                                              .appThemeColors
                                              .textSecondary,
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(height: 8.h),
                                      Text(
                                        currentLocalizations.tryAdjustingSearchFilters,
                                        style: TextStyle(
                                          color: context
                                              .appThemeColors
                                              .textTertiary,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          else
                            SliverPadding(
                              padding: EdgeInsets.symmetric(horizontal: 8.w),
                              sliver: SliverList(
                                delegate: SliverChildBuilderDelegate((
                                  context,
                                  index,
                                ) {
                                  final payment = state.payments[index];
                                  return PaymentCardWidget(
                                    key: ValueKey('payment_${payment.id}'),
                                    payment: payment,
                                    onTap: () =>
                                        _navigateToPaymentDetails(payment.id),
                                  );
                                }, childCount: state.payments.length),
                              ),
                            ),
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.all(8.w),
                              child: PaginationWidget(
                                currentPageSize: _pageSize,
                                onPageSizeChanged: _handlePageSizeChanged,
                                pagination: state.pagination,
                                onPageChanged: _handlePageChanged,
                              ),
                            ),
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
      },
    );
  }
}
