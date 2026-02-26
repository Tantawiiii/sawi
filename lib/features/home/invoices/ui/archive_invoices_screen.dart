import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../payments/ui/widgets/pagination_widget.dart';
import '../cubit/archive_invoices_cubit.dart';
import '../models/invoices_list_response_model.dart';
import '../models/invoice_model.dart';
import '../repository/invoices_repository.dart';
import 'archive_invoice_details_screen.dart';
import 'widgets/invoice_cards_list_widget.dart';

class ArchiveInvoicesScreen extends StatefulWidget {
  const ArchiveInvoicesScreen({super.key});

  @override
  State<ArchiveInvoicesScreen> createState() => _ArchiveInvoicesScreenState();
}

class _ArchiveInvoicesScreenState extends State<ArchiveInvoicesScreen> {
  int _currentPage = 1;
  int _perPage = 10;

  void _loadArchiveInvoices(BuildContext context) {
    context.read<ArchiveInvoicesCubit>().getArchiveInvoices(
          page: _currentPage,
          perPage: _perPage,
        );
  }

  void _handlePageSizeChanged(int size) {
    setState(() {
      _perPage = size;
      _currentPage = 1;
    });
    _loadArchiveInvoices(context);
  }

  void _handlePageChanged(PaginationModel pagination, int page) {
    if (page == pagination.currentPage) return;
    setState(() {
      _currentPage = page;
    });
    _loadArchiveInvoices(context);
  }

  void _navigateToDetails(InvoiceModel invoice) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ArchiveInvoiceDetailsScreen(invoice: invoice),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);

    return BlocProvider(
      create: (context) => ArchiveInvoicesCubit(
        repository: di.sl<InvoicesRepository>(),
      )..getArchiveInvoices(
          page: _currentPage,
          perPage: _perPage,
        ),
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
            loc.archivedInvoices,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(8.w),
            child: BlocBuilder<ArchiveInvoicesCubit, ArchiveInvoicesState>(
              builder: (context, state) {
                if (state is ArchiveInvoicesLoading ||
                    state is ArchiveInvoicesInitial) {
                  return Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is ArchiveInvoicesError) {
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
                            color: context.appThemeColors.textSecondary,
                            fontSize: 16.sp,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 16.h),
                        PrimaryButton(
                          title: loc.retry,
                          onPressed: () => _loadArchiveInvoices(context),
                          backgroundColor: AppColors.secondary,
                          foregroundColor: context.appThemeColors.textPrimary,
                        ),
                      ],
                    ),
                  );
                } else if (state is ArchiveInvoicesSuccess) {
                  final invoices = state.invoices;
                  final pagination = state.pagination;

                  if (invoices.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(24.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.archive_outlined,
                              size: 64.sp,
                              color: context.appThemeColors.textTertiary,
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              loc.noInvoicesFound,
                              style: TextStyle(
                                color: context.appThemeColors.textSecondary,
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

                  final totalAmount = invoices.fold(
                    0.0,
                    (sum, invoice) => sum + invoice.totalAmount,
                  );

                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                loc.archivedInvoices,
                                style: TextStyle(
                                  color: context.appThemeColors.textPrimary,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                '${loc.total}: ${invoices.length}',
                                style: TextStyle(
                                  color: context.appThemeColors.textSecondary,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                '${loc.totalAmount}: ${totalAmount.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: context.appThemeColors.textSecondary,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),
                        InvoiceCardsListWidget(
                          invoices: invoices,
                          onInvoiceTap: _navigateToDetails,
                        ),
                        SizedBox(height: 16.h),
                        PaginationWidget(
                          currentPageSize: _perPage,
                          onPageSizeChanged: _handlePageSizeChanged,
                          pagination: pagination,
                          onPageChanged: (page) =>
                              _handlePageChanged(pagination, page),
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

