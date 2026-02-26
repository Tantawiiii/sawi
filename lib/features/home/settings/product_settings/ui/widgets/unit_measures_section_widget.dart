import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../../core/constant/app_texts.dart';
import '../../models/unit_measure_model.dart';

class UnitMeasuresSectionWidget extends StatelessWidget {
  const UnitMeasuresSectionWidget({
    super.key,
    required this.unitMeasures,
    required this.onEdit,
    required this.onDelete,
    required this.onAdd,
  });

  final List<UnitMeasureModel> unitMeasures;
  final Function(int index) onEdit;
  final Function(int index) onDelete;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.appThemeColors.border.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.rule_sharp,
                color: context.appThemeColors.textPrimary,
                size: 24.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                loc.unitMeasures,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: onAdd,
                icon: Icon(
                  Icons.add,
                  size: 18.sp,
                  color: Colors.blueAccent,
                ),
                label: Text(
                  loc.add,
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Table(
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(1),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: context.appThemeColors.border.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                ),
                children: [
                  _buildHeaderCell(context, loc.name),
                  _buildHeaderCell(context, loc.nameAr),
                  _buildHeaderCell(context, loc.actions),
                ],
              ),
              ...unitMeasures.asMap().entries.map((entry) {
                final index = entry.key;
                final unitMeasure = entry.value;
                return TableRow(
                  children: [
                    _buildDataCell(context, unitMeasure.nameEn),
                    _buildDataCell(context, unitMeasure.nameAr),
                    _buildActionCell(
                      onEdit: () => onEdit(index),
                      onDelete: () => onDelete(index),
                    ),
                  ],
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(BuildContext context, String text) {
    final c = context.appThemeColors;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
      child: Text(
        text,
        style: TextStyle(
          color: c.textSecondary,
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildDataCell(BuildContext context, String text) {
    final c = context.appThemeColors;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
      child: Text(
        text,
        style: TextStyle(
          color: c.textPrimary,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildActionCell({
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            color: Colors.blueGrey,
            iconSize: 20.sp,
            onPressed: onEdit,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            color: Colors.red,
            iconSize: 20.sp,
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
