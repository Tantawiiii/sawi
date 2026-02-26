import 'package:flutter/material.dart';

import '../../../../../core/shared/widgets/primary_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/app_localizations.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../../../invoices/ui/widgets/invoice_table_shimmer_widget.dart';
import '../../cubits/invoice_status_counts_cubit.dart';
import 'invoice_status_card_widget.dart';

class InvoiceStatusSectionWidget extends StatelessWidget {
  const InvoiceStatusSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InvoiceStatusCountsCubit, InvoiceStatusCountsState>(
      builder: (context, state) {
        if (state is InvoiceStatusCountsLoading) {
          return InvoiceTableShimmerWidget();
        }

        if (state is InvoiceStatusCountsError) {
          return _buildErrorState(
            context,
            state.message,
            LocalizationProvider.localizationsOf(context),
          );
        }

        if (state is InvoiceStatusCountsSuccess) {
          final loc = LocalizationProvider.localizationsOf(context);
          final d = state.data;
          final total =
              d.paid + d.partially + d.pending + d.draft + d.cancelled;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                loc.invoiceStatus,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 16.h),
              InvoiceStatusCardWidget(
                count: d.paid,
                total: total,
                label: loc.paid,
                gradientColors: const [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
              ),
              SizedBox(height: 12.h),
              InvoiceStatusCardWidget(
                count: d.partially,
                total: total,
                label: loc.partiallyStatus,
                gradientColors: const [Color(0xFF0F766E), Color(0xFF14B8A6)],
              ),
              SizedBox(height: 12.h),
              InvoiceStatusCardWidget(
                count: d.pending,
                total: total,
                label: loc.pending,
                gradientColors: const [Color(0xFF7C2D12), Color(0xFFF97316)],
              ),
              SizedBox(height: 12.h),
              InvoiceStatusCardWidget(
                count: d.draft,
                total: total,
                label: loc.draftStatus,
                gradientColors: const [Color(0xFF374151), Color(0xFF6B7280)],
              ),
              SizedBox(height: 12.h),
              InvoiceStatusCardWidget(
                count: d.cancelled,
                total: total,
                label: loc.cancelledStatus,
                gradientColors: const [Color(0xFF7F1D1D), Color(0xFFEF4444)],
              ),
            ],
          );
        }

        // Initial state
        return InvoiceTableShimmerWidget();
      },
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    String message,
    AppLocalizations loc,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.invoiceStatus,
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Colors.red.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
          ),
          child: Column(
            children: [
              Icon(Icons.error_outline, color: Colors.red, size: 24.sp),
              SizedBox(height: 8.h),
              Text(
                message,
                style: TextStyle(color: Colors.red, fontSize: 14.sp),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              PrimaryButton(
                title: loc.retry,
                onPressed: () {
                  context
                      .read<InvoiceStatusCountsCubit>()
                      .getInvoiceStatusCounts(forceRefresh: true);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
