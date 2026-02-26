import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import 'disabled_text_field_widget.dart';

class BasicInformationSectionWidget extends StatelessWidget {
  const BasicInformationSectionWidget({
    super.key,
    required this.companyNameController,
    required this.telephoneController,
    required this.taxNumberController,
  });

  final TextEditingController companyNameController;
  final TextEditingController telephoneController;
  final TextEditingController taxNumberController;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Container(
      padding: EdgeInsets.all(8.w),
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
                Icons.dashboard_outlined,
                color: context.appThemeColors.textPrimary,
                size: 20.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                loc.basicInformation,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          DisabledTextFieldWidget(
            label: loc.companyName,
            controller: companyNameController,
            helperText: loc.companyNameCantBeChanged,
          ),
          SizedBox(height: 20.h),
          DisabledTextFieldWidget(
            label: loc.telephoneNumber,
            controller: telephoneController,
            helperText: loc.telephoneCantBeChanged,
          ),
          SizedBox(height: 20.h),
          DisabledTextFieldWidget(
            label: loc.taxNumber,
            controller: taxNumberController,
            helperText: loc.taxNumberCantBeEdited,
          ),
        ],
      ),
    );
  }
}

