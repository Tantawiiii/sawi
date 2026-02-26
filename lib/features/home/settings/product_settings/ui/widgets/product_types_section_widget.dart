import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../../core/constant/app_texts.dart';
import '../../models/product_type_model.dart';

class ProductTypesSectionWidget extends StatelessWidget {
  const ProductTypesSectionWidget({
    super.key,
    required this.productTypes,
    required this.onToggleActive,
    required this.onDelete,
    required this.onAdd,
  });

  final List<ProductTypeModel> productTypes;
  final Function(int index) onToggleActive;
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
                Icons.inventory_2_outlined,
                color: context.appThemeColors.textPrimary,
                size: 24.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                loc.productTypes,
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
                  color: AppColors.secondary,
                ),
                label: Text(
                  loc.add,
                  style: TextStyle(
                    color: AppColors.secondary,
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
              1: FlexColumnWidth(1.5),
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
                  _buildHeaderCell(context, loc.isActive),
                  _buildHeaderCell(context, loc.actions),
                ],
              ),
              ...productTypes.asMap().entries.map((entry) {
                final index = entry.key;
                final productType = entry.value;
                return TableRow(
                  children: [
                    _buildDataCell(context, productType.name),
                    _buildToggleCell(productType.isActive, () {
                      onToggleActive(index);
                    }),
                    _buildActionCell(() {
                      onDelete(index);
                    }),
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

  Widget _buildToggleCell(bool isActive, VoidCallback onTap) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      child: GestureDetector(
        onTap: onTap,
        child: Switch(
          value: isActive,
          onChanged: (_) => onTap(),
          activeColor: AppColors.secondary,
        ),
      ),
    );
  }

  Widget _buildActionCell(VoidCallback onDelete) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      child: GestureDetector(
        onTap: onDelete,
        child: Icon(Icons.delete_outline, color: Colors.red, size: 20.sp),
      ),
    );
  }
}
