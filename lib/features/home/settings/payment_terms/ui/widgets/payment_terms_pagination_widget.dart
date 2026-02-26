import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';

class PaymentTermsPaginationWidget extends StatelessWidget {
  const PaymentTermsPaginationWidget({
    super.key,
    required this.selectedItemsPerPage,
    required this.onItemsPerPageChanged,
  });

  final int selectedItemsPerPage;
  final Function(int) onItemsPerPageChanged;

  final List<int> itemsPerPageOptions = const [4, 5, 10, 20, 40];

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Wrap(
      spacing: 6.w,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          loc.totalViewInPage,
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        ...itemsPerPageOptions.map((count) {
          final isSelected = selectedItemsPerPage == count;
          return GestureDetector(
            onTap: () => onItemsPerPageChanged(count),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.secondary
                    : context.appThemeColors.surfaceVariant,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: isSelected
                      ? AppColors.secondary
                      : context.appThemeColors.border.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  color: isSelected
                      ? context.appThemeColors.textPrimary
                      : context.appThemeColors.textSecondary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
