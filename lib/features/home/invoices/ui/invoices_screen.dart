import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_assets.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../../../core/routing/app_routes.dart';
import '../cubit/invoice_statistics_cubit.dart';
import '../cubit/invoices_list_cubit.dart';
import '../cubit/archive_invoices_cubit.dart';
import '../models/invoice_sumary_card_model.dart';
import 'widgets/invoice_cards_list_widget.dart';
import 'widgets/invoice_search_filter_widget.dart';
import 'widgets/invoice_summary_cards_shimmer_widget.dart';
import 'widgets/invoice_summary_cards_widget.dart';
import 'widgets/invoice_table_shimmer_widget.dart';
import '../../payments/ui/widgets/pagination_widget.dart';

class InvoicesScreen extends StatefulWidget {
  const InvoicesScreen({super.key});

  @override
  State<InvoicesScreen> createState() => _InvoicesScreenState();
}

class _InvoicesScreenState extends State<InvoicesScreen> {
  int _currentPage = 1;
  int _perPage = 10;
  final int _archiveCurrentPage = 1;
  final int _archivePerPage = 10;
  String? _invoiceReference;
  String? _clientName;
  String? _status;
  double? _minValue;
  double? _maxValue;
  DateTime? _fromDate;
  DateTime? _toDate;

  void _loadInvoices(BuildContext context, {bool forceRefresh = false}) {
    context.read<InvoicesListCubit>().getInvoices(
      page: _currentPage,
      perPage: _perPage,
      invoiceReference: _invoiceReference,
      clientName: _clientName,
      status: _status,
      minValue: _minValue,
      maxValue: _maxValue,
      fromDate: _fromDate,
      toDate: _toDate,
      forceRefresh: forceRefresh,
    );
  }

  void _loadArchiveInvoices(BuildContext context) {
    context.read<ArchiveInvoicesCubit>().getArchiveInvoices(
          page: _archiveCurrentPage,
          perPage: _archivePerPage,
        );
  }

  void _handleSearch(
    BuildContext context,
    String referenceNumber,
    String clientName,
    String? status,
    double? minValue,
    double? maxValue,
    DateTime? startDate,
    DateTime? endDate,
  ) {
    setState(() {
      _invoiceReference = referenceNumber.trim().isEmpty ? null : referenceNumber.trim();
      _clientName = clientName.trim().isEmpty ? null : clientName.trim();
      _status = (status == null || status.isEmpty) ? null : status;
      _minValue = minValue;
      _maxValue = maxValue;
      _fromDate = startDate;
      _toDate = endDate;
      _currentPage = 1;
    });
    if (!mounted) return;
    _loadInvoices(context, forceRefresh: true);
  }

  void _handleReset(BuildContext context) {
    setState(() {
      _invoiceReference = null;
      _clientName = null;
      _status = null;
      _minValue = null;
      _maxValue = null;
      _fromDate = null;
      _toDate = null;
      _currentPage = 1;
    });
    _loadInvoices(context);
  }

  void _handleAddInvoice() {
    Navigator.of(context).pushNamed(AppRoutes.createInvoice);
  }

  Future<void> _handleRefresh(BuildContext context) async {
    final statisticsCubit = context.read<InvoiceStatisticsCubit>();
    final invoicesCubit = context.read<InvoicesListCubit>();

    await Future.wait([
      statisticsCubit.getInvoiceStatistics(forceRefresh: true),
      invoicesCubit.getInvoices(
        page: _currentPage,
        perPage: _perPage,
        invoiceReference: _invoiceReference,
        clientName: _clientName,
        status: _status,
        minValue: _minValue,
        maxValue: _maxValue,
        fromDate: _fromDate,
        toDate: _toDate,
        forceRefresh: true,
      ),
    ]);
  }

  List<InvoiceSummaryCard> _getSummaryCardsFromStatistics(
    InvoiceStatisticsSuccess state,
    dynamic loc,
  ) {
    final stats = state.statistics.data;
    return [
      InvoiceSummaryCard(
        title: loc.paidInvoices,
        amount: stats.paid.totalAmount,
        total: stats.paid.count,
        svgAsset: AppAssets.sarWhiteSvg,
      ),
      InvoiceSummaryCard(
        title: loc.pendingInvoices,
        amount: stats.pending.totalAmount,
        total: stats.pending.count,
        icon: Icons.description,
      ),
      InvoiceSummaryCard(
        title: loc.draftInvoices,
        amount: stats.draft.totalAmount,
        total: stats.draft.count,
        icon: Icons.access_time,
      ),
      InvoiceSummaryCard(
        title: loc.archivedInvoices,
        icon: Icons.archive_outlined,
        onTap: () {
          Navigator.of(context).pushNamed(AppRoutes.archiveInvoices);
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di.sl<InvoiceStatisticsCubit>()),
        BlocProvider(create: (context) => di.sl<InvoicesListCubit>()),
      ],
      child: Scaffold(
        backgroundColor: context.appThemeColors.background,
        floatingActionButton: FloatingActionButton(
          onPressed: _handleAddInvoice,
          backgroundColor: AppColors.secondary,
          child: Icon(Icons.add, color: context.appThemeColors.textPrimary),
        ),
        body: SafeArea(
          child: Builder(
            builder: (context) => RefreshIndicator(
              onRefresh: () => _handleRefresh(context),
              color: AppColors.primary,
              backgroundColor: context.appThemeColors.surface,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(8.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocBuilder<InvoiceStatisticsCubit, InvoiceStatisticsState>(
                      builder: (context, state) {
                        if (state is InvoiceStatisticsInitial) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            context
                                .read<InvoiceStatisticsCubit>()
                                .getInvoiceStatistics();
                          });
                          return const InvoiceSummaryCardsShimmerWidget();
                        } else if (state is InvoiceStatisticsLoading) {
                          return const InvoiceSummaryCardsShimmerWidget();
                        } else if (state is InvoiceStatisticsSuccess) {
                          final loc = LocalizationProvider.localizationsOf(
                            context,
                          );
                          final summaryCards = _getSummaryCardsFromStatistics(
                            state,
                            loc,
                          );
                          return InvoiceSummaryCardsWidget(
                            summaryCards: summaryCards,
                          );
                        } else if (state is InvoiceStatisticsError) {
                          final loc = LocalizationProvider.localizationsOf(
                            context,
                          );
                          return Container(
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: context.appThemeColors.surface,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: context.appThemeColors.border
                                    .withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  state.message,
                                  style: TextStyle(
                                    color: context.appThemeColors.textSecondary,
                                    fontSize: 14.sp,
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                PrimaryButton(
                                  title: loc.retry,
                                  onPressed: () {
                                    context
                                        .read<InvoiceStatisticsCubit>()
                                        .getInvoiceStatistics();
                                  },
                                ),
                              ],
                            ),
                          );
                        }
                        return const InvoiceSummaryCardsShimmerWidget();
                      },
                    ),
                    SizedBox(height: 24.h),
                    Builder(
                      builder: (context) => InvoiceSearchFilterWidget(
                        onSearch:
                            (
                              ref,
                              client,
                              status,
                              minVal,
                              maxVal,
                              startDate,
                              endDate,
                            ) {
                              _handleSearch(
                                context,
                                ref,
                                client,
                                status,
                                minVal,
                                maxVal,
                                startDate,
                                endDate,
                              );
                            },
                        onReset: () => _handleReset(context),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    BlocBuilder<InvoicesListCubit, InvoicesListState>(
                      builder: (context, state) {
                        if (state is InvoicesListInitial) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            _loadInvoices(context);
                          });
                          return const InvoiceTableShimmerWidget();
                        } else if (state is InvoicesListLoading) {
                          return const InvoiceTableShimmerWidget();
                        } else if (state is InvoicesListSuccess) {
                          return Column(
                            children: [
                              InvoiceCardsListWidget(
                                invoices: state.invoices,
                                onInvoiceTap: (invoice) async {
                                  await Navigator.of(context).pushNamed(
                                    AppRoutes.invoiceDetails,
                                    arguments: invoice.id,
                                  );
                                  _handleRefresh(context);
                                },
                              ),
                              SizedBox(height: 24.h),
                              PaginationWidget(
                                currentPageSize: _perPage,
                                onPageSizeChanged: (size) {
                                  setState(() {
                                    _perPage = size;
                                    _currentPage = 1;
                                  });
                                  _loadInvoices(context);
                                },
                              ),
                              // Page Navigation
                              if (state.pagination.lastPage > 1)
                                Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.h),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      IconButton(
                                        onPressed:
                                            state.pagination.currentPage > 1
                                            ? () {
                                                setState(() {
                                                  _currentPage =
                                                      state
                                                          .pagination
                                                          .currentPage -
                                                      1;
                                                });
                                                _loadInvoices(context);
                                              }
                                            : null,
                                        icon: const Icon(Icons.chevron_left),
                                        color:
                                            context.appThemeColors.textPrimary,
                                      ),
                                      SizedBox(width: 16.w),
                                      Text(
                                        '${LocalizationProvider.localizationsOf(context).page} ${state.pagination.currentPage} ${LocalizationProvider.localizationsOf(context).of} ${state.pagination.lastPage}',
                                        style: TextStyle(
                                          color: context
                                              .appThemeColors
                                              .textPrimary,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(width: 16.w),
                                      IconButton(
                                        onPressed:
                                            state.pagination.currentPage <
                                                state.pagination.lastPage
                                            ? () {
                                                setState(() {
                                                  _currentPage =
                                                      state
                                                          .pagination
                                                          .currentPage +
                                                      1;
                                                });
                                                _loadInvoices(context);
                                              }
                                            : null,
                                        icon: const Icon(Icons.chevron_right),
                                        color:
                                            context.appThemeColors.textPrimary,
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          );
                        } else if (state is InvoicesListError) {
                          final loc = LocalizationProvider.localizationsOf(
                            context,
                          );
                          return Container(
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: context.appThemeColors.surface,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: context.appThemeColors.border
                                    .withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  state.message,
                                  style: TextStyle(
                                    color: context.appThemeColors.textSecondary,
                                    fontSize: 14.sp,
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                PrimaryButton(
                                  title: loc.retry,
                                  onPressed: () => _loadInvoices(context),
                                ),
                              ],
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
