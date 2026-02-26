import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';

class PersonalInformationSectionWidget extends StatelessWidget {
  const PersonalInformationSectionWidget({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.companyEmailController,
    required this.currentPasswordController,
    required this.newPasswordController,
    required this.confirmPasswordController,
    required this.showCurrentPassword,
    required this.showNewPassword,
    required this.showConfirmPassword,
    required this.onToggleCurrentPasswordVisibility,
    required this.onToggleNewPasswordVisibility,
    required this.onToggleConfirmPasswordVisibility,
  });

  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController companyEmailController;
  final TextEditingController currentPasswordController;
  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;
  final bool showCurrentPassword;
  final bool showNewPassword;
  final bool showConfirmPassword;
  final VoidCallback onToggleCurrentPasswordVisibility;
  final VoidCallback onToggleNewPasswordVisibility;
  final VoidCallback onToggleConfirmPasswordVisibility;

  @override
  Widget build(BuildContext context) {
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
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.info_outline,
                  color: AppColors.secondary,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                LocalizationProvider.localizationsOf(context).personalInformation,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          _buildTextField(
            context,
            label: LocalizationProvider.localizationsOf(context).firstName,
            controller: firstNameController,
          ),
          SizedBox(height: 16.h),
          _buildTextField(
            context,
            label: LocalizationProvider.localizationsOf(context).lastName,
            controller: lastNameController,
          ),
          SizedBox(height: 16.h),
          _buildDisabledEmailField(context),
          SizedBox(height: 16.h),
          _buildPasswordField(
            context,
            label: LocalizationProvider.localizationsOf(context).currentPassword,
            controller: currentPasswordController,
            showPassword: showCurrentPassword,
            onToggleVisibility: onToggleCurrentPasswordVisibility,
          ),
          SizedBox(height: 16.h),
          _buildPasswordField(
            context,
            label: LocalizationProvider.localizationsOf(context).newPassword,
            controller: newPasswordController,
            showPassword: showNewPassword,
            onToggleVisibility: onToggleNewPasswordVisibility,
            hint: LocalizationProvider.localizationsOf(context).enterNewPassword,
          ),
          SizedBox(height: 16.h),
          _buildPasswordField(
            context,
            label: LocalizationProvider.localizationsOf(context).confirmPassword,
            controller: confirmPasswordController,
            showPassword: showConfirmPassword,
            onToggleVisibility: onToggleConfirmPasswordVisibility,
            hint: LocalizationProvider.localizationsOf(context).reEnterNewPasswordToConfirm,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    BuildContext context, {
    required String label,
    required TextEditingController controller,
    String? hint,
  }) {
    final c = context.appThemeColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: c.textTertiary,
              fontSize: 15.sp,
            ),
            filled: true,
            fillColor: c.surfaceVariant,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: c.border, width: 1.5),
              borderRadius: BorderRadius.circular(14.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDisabledEmailField(BuildContext context) {
    final c = context.appThemeColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocalizationProvider.localizationsOf(context).companyEmail,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: companyEmailController,
          enabled: false,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: c.surfaceVariant.withValues(alpha: 0.5),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: c.border, width: 1.5),
              borderRadius: BorderRadius.circular(14.r),
            ),
            disabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: c.border, width: 1.5),
              borderRadius: BorderRadius.circular(14.r),
            ),
            suffixIcon: Padding(
              padding: EdgeInsets.all(12.w),
              child: Icon(
                Icons.block,
                color: c.textTertiary,
                size: 20.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(
    BuildContext context, {
    required String label,
    required TextEditingController controller,
    required bool showPassword,
    required VoidCallback onToggleVisibility,
    String? hint,
  }) {
    final c = context.appThemeColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          obscureText: !showPassword,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: c.textTertiary,
              fontSize: 15.sp,
            ),
            filled: true,
            fillColor: c.surfaceVariant,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: c.border, width: 1.5),
              borderRadius: BorderRadius.circular(14.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(14.r),
            ),
            suffixIcon: IconButton(
              icon: Icon(
                showPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                color: c.textSecondary,
                size: 20.sp,
              ),
              onPressed: onToggleVisibility,
            ),
          ),
        ),
      ],
    );
  }
}

