import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sawi/core/di/inject.dart' as di;
import 'package:sawi/features/home/dashboard/cubits/invoice_status_counts_cubit.dart';
import 'package:sawi/features/home/dashboard/ui/widgets/invoice_status_section_widget.dart';
import 'package:sawi/features/home/dashboard/ui/widgets/payment_status_widget.dart';
import 'package:sawi/features/home/dashboard/ui/widgets/revenue_overview_widget.dart';
import 'package:sawi/features/home/dashboard/ui/widgets/top_clients_widget.dart';
import 'package:sawi/features/home/dashboard/models/client_model.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          di.sl<InvoiceStatusCountsCubit>()..getInvoiceStatusCounts(),
      child: const _DashboardScreenContent(),
    );
  }
}

class _DashboardScreenContent extends StatelessWidget {
  const _DashboardScreenContent();

  @override
  Widget build(BuildContext context) {
    final double totalRevenue = 482390.0;
    final double revenueIncrease = 12.0;

    final double receivables = 32100.0;
    final double payables = 24500.0;

    final clients = [
      ClientModel(
        id: '1',
        companyName: 'Qaws company',
        amount: 15200.0,
        status: ClientPaymentStatus.overdue,
      ),
      ClientModel(
        id: '2',
        companyName: 'Qaws company',
        amount: 15200.0,
        status: ClientPaymentStatus.pending,
      ),
      ClientModel(
        id: '3',
        companyName: 'Qaws company',
        amount: 15200.0,
        status: ClientPaymentStatus.paid,
      ),
    ];

    return Scaffold(
      backgroundColor: context.appThemeColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Column(
            children: [
              SizedBox(height: 24.h),
              RevenueOverviewWidget(
                totalRevenue: totalRevenue,
                revenueIncrease: revenueIncrease,
              ),
              SizedBox(height: 24.h),
              const InvoiceStatusSectionWidget(),
              SizedBox(height: 24.h),
              PaymentStatusWidget(receivables: receivables, payables: payables),
              SizedBox(height: 24.h),
              TopClientsWidget(clients: clients),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}
