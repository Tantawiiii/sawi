import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';

class RevenueOverviewWidget extends StatelessWidget {
  final double totalRevenue;
  final double revenueIncrease;
  final List<FlSpot>? chartData;

  const RevenueOverviewWidget({
    super.key,
    required this.totalRevenue,
    required this.revenueIncrease,
    this.chartData,
  });

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final List<FlSpot> spots = chartData ??
        [
          const FlSpot(0, 3),
          const FlSpot(1, 4),
          const FlSpot(2, 3.5),
          const FlSpot(3, 5),
          const FlSpot(4, 4.5),
          const FlSpot(5, 6),
          const FlSpot(6, 5.5),
        ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            context.appThemeColors.surface,
            context.appThemeColors.surfaceVariant,
          ],
        ),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: context.appThemeColors.border.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Stack(
        children: [

          Positioned.fill(
            child: Opacity(
              opacity: 0.3,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: AppColors.secondary,
                      barWidth: 2,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                loc.revenueOverview,
                style: TextStyle(
                  color: context.appThemeColors.textSecondary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                '${loc.sar} ${totalRevenue.toStringAsFixed(0)}',
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(
                    Icons.trending_up,
                    color: AppColors.success,
                    size: 18.sp,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '+${revenueIncrease.toStringAsFixed(0)}% ${loc.thisMonth}',
                    style: TextStyle(
                      color: AppColors.success,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

