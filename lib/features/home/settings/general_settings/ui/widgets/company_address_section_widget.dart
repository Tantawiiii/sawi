import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import 'package:sawi/features/home/company_profile/repository/company_profile_repository.dart';
import 'address_text_field_widget.dart';

class CompanyAddressSectionWidget extends StatelessWidget {
  const CompanyAddressSectionWidget({
    super.key,
    required this.streetAddress1Controller,
    required this.streetAddress2Controller,
    required this.cities,
    required this.selectedCityId,
    required this.onCityChanged,
    this.isLoadingCities = false,
  });

  final TextEditingController streetAddress1Controller;
  final TextEditingController streetAddress2Controller;
  final List<CityItem> cities;
  final int? selectedCityId;
  final ValueChanged<int?> onCityChanged;
  final bool isLoadingCities;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.appThemeColors.border.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                color: context.appThemeColors.textPrimary,
                size: 20.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                loc.companyAddress,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          AddressTextFieldWidget(
            label: loc.streetAddress1,
            controller: streetAddress1Controller,
            hint: loc.streetAddress1Hint,
          ),
          SizedBox(height: 20.h),
          AddressTextFieldWidget(
            label: loc.streetAddress2Optional,
            controller: streetAddress2Controller,
            hint: loc.streetAddress2Hint,
          ),
          SizedBox(height: 20.h),
          DropdownButtonFormField<int>(
            value: selectedCityId != null && cities.any((c) => c.id == selectedCityId)
                ? selectedCityId
                : null,
            items: cities
                .map(
                  (city) => DropdownMenuItem<int>(
                    value: city.id,
                    child: Text(city.name),
                  ),
                )
                .toList(),
            onChanged: isLoadingCities ? null : onCityChanged,
            decoration: InputDecoration(
              labelText: loc.city,
              hintText: loc.selectCity,
              labelStyle: TextStyle(color: context.appThemeColors.textTertiary),
              filled: true,
              fillColor: context.appThemeColors.surfaceVariant,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: context.appThemeColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: context.appThemeColors.border),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

