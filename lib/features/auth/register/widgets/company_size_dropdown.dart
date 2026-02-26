import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../models/company_size_model.dart';

class CompanySizeDropdown extends StatelessWidget {
  const CompanySizeDropdown({
    super.key,
    required this.selectedCompanySizeId,
    required this.onChanged,
    this.companySizes,
    this.validator,
    this.isLoading = false,
  });

  final int? selectedCompanySizeId;
  final Function(int?) onChanged;
  final List<CompanySizeModel>? companySizes;
  final String? Function(int?)? validator;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    
    return Container(
      decoration: BoxDecoration(
        color: context.appThemeColors.surfaceVariant,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: context.appThemeColors.border, width: 1.5),
      ),
      child: DropdownButtonFormField<int>(
        value: selectedCompanySizeId,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
        dropdownColor: context.appThemeColors.surface,
        style: TextStyle(
          color: context.appThemeColors.textPrimary,
          fontSize: 15.sp,
          fontWeight: FontWeight.w500,
        ),
        hint: Text(
          isLoading ? 'Loading...' : localizations.chooseCompanySize,
          style: TextStyle(color: context.appThemeColors.textTertiary, fontSize: 15.sp),
        ),
        icon: isLoading
            ? SizedBox(
                width: 20.w,
                height: 20.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primary,
                ),
              )
            : Icon(
                Icons.keyboard_arrow_down,
                color: context.appThemeColors.textSecondary,
                size: 24.sp,
              ),
        items: companySizes?.map((size) {
          return DropdownMenuItem<int>(
            value: size.id,
            child: Text(size.sizeNumber),
          );
        }).toList(),
        onChanged: isLoading ? null : onChanged,
        validator: validator != null ? (value) => validator!(value) : null,
      ),
    );
  }
}
