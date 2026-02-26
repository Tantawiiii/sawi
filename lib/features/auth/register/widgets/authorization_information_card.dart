import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/app_text_field.dart';
import 'pdf_upload_section.dart';

class AuthorizationInformationCard extends StatelessWidget {
  const AuthorizationInformationCard({
    super.key,
    required this.authorizedPersonFullNameController,
    required this.authorizedPersonNationalIdController,
    required this.authorizationLetter,
    required this.onAuthorizationLetterChanged,
  });

  final TextEditingController authorizedPersonFullNameController;
  final TextEditingController authorizedPersonNationalIdController;
  final File? authorizationLetter;
  final Function(File?) onAuthorizationLetterChanged;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: context.appThemeColors.border.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          _buildSectionHeader(
            context,
            icon: Icons.grid_view_outlined,
            title: localizations.authorizationInformation,
          ),
          SizedBox(height: 24.h),

          Text(
            localizations.authorizedPersonFullName,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: authorizedPersonFullNameController,
            hint: localizations.authorizedPersonFullNameHint,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterAuthorizedPersonFullName;
              }
              final nameParts = value
                  .trim()
                  .split(' ')
                  .where((part) => part.isNotEmpty)
                  .toList();
              if (nameParts.length < 2) {
                return localizations.pleaseEnterFirstAndLastName;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          Text(
            localizations.authorizedPersonNationalId,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: authorizedPersonNationalIdController,
            hint: localizations.authorizedPersonNationalIdHint,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterAuthorizedPersonNationalId;
              }
              final nationalIdRegex = RegExp(r'^[12]\d{9}$');
              if (!nationalIdRegex.hasMatch(value)) {
                return localizations.pleaseEnterValidNationalId;
              }
              return null;
            },
          ),
          SizedBox(height: 24.h),

          // Official Authorization Letter
          Text(
            localizations.officialAuthorizationLetter,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            localizations.uploadAttestedLetter,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            localizations.fromMinistryOfCommerce,
            style: TextStyle(
              color: context.appThemeColors.textTertiary,
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 8.h),
          PdfUploadSection(
            selectedFile: authorizationLetter,
            onPickFile: onAuthorizationLetterChanged,
            onRemoveFile: () {
              onAuthorizationLetterChanged(null);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required IconData icon,
    required String title,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20.sp),
        ),
        SizedBox(width: 12.w),
        Text(
          title,
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}
