import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../models/city_model.dart';

class CityDropdown extends StatelessWidget {
  const CityDropdown({
    super.key,
    this.selectedCityId,
    this.cities,
    this.isLoading = false,
    this.onChanged,
    this.validator,
  });

  final int? selectedCityId;
  final List<CityModel>? cities;
  final bool isLoading;
  final ValueChanged<int?>? onChanged;
  final FormFieldValidator<int>? validator;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    
    return DropdownButtonFormField<int>(
      value: selectedCityId,
      decoration: InputDecoration(
        hintText: localizations.chooseCity,
        hintStyle: TextStyle(color: context.appThemeColors.textPrimary, fontSize: 14.sp),
        filled: true,
        fillColor: context.appThemeColors.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppColors.error, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppColors.error, width: 1.5),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      ),
      items: isLoading
          ? null
          : cities?.map((city) {
              return DropdownMenuItem<int>(
                value: city.id,
                child: Text(
                  city.nameEn,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 14.sp,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              );
            }).toList(),
      onChanged: isLoading ? null : onChanged,
      validator: validator,
      isExpanded: true,
      icon: isLoading
          ? SizedBox(
              width: 20.w,
              height: 20.h,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            )
          : Icon(
              Icons.keyboard_arrow_down,
              color: context.appThemeColors.textTertiary,
              size: 24.sp,
            ),
    );
  }
}
