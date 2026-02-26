import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/app_text_field.dart';
import 'pdf_upload_section.dart';

class LegalInformationCard extends StatelessWidget {
  const LegalInformationCard({
    super.key,
    required this.commercialRegistrationNumberController,
    required this.taxIdNumberController,
    required this.commercialRegistrationCertificate,
    required this.zatcaCertificate,
    required this.addressProof,
    required this.onCommercialRegistrationCertificateChanged,
    required this.onZatcaCertificateChanged,
    required this.onAddressProofChanged,
  });

  final TextEditingController commercialRegistrationNumberController;
  final TextEditingController taxIdNumberController;
  final File? commercialRegistrationCertificate;
  final File? zatcaCertificate;
  final File? addressProof;
  final Function(File?) onCommercialRegistrationCertificateChanged;
  final Function(File?) onZatcaCertificateChanged;
  final Function(File?) onAddressProofChanged;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.appThemeColors.border.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Commercial Registration Section
          _buildSectionHeader(
            context,
            icon: Icons.grid_view_outlined,
            title: localizations.commercialRegistration,
          ),
          SizedBox(height: 16.h),
          Text(
            localizations.commercialRegistrationNumber,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: commercialRegistrationNumberController,
            hint: localizations.commercialRegistrationNumberHint,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterCommercialRegistrationNumber;
              }
              if (value.length != 10) {
                return localizations.pleaseEnterValidCommercialRegistrationNumber;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          Text(
            localizations.commercialRegistrationCertificate,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          PdfUploadSection(
            selectedFile: commercialRegistrationCertificate,
            onPickFile: onCommercialRegistrationCertificateChanged,
            onRemoveFile: () {
              onCommercialRegistrationCertificateChanged(null);
            },
          ),
          SizedBox(height: 24.h),
          
          // Tax Information Section
          _buildSectionHeader(
            context,
            icon: Icons.grid_view_outlined,
            title: localizations.taxInformation,
          ),
          SizedBox(height: 16.h),
          Text(
            localizations.taxIdNumber,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: taxIdNumberController,
            hint: localizations.taxIdNumberHint,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(15),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterTaxIdNumber;
              }
              if (value.length != 15) {
                return localizations.pleaseEnterValidTaxIdNumber;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          Text(
            localizations.zatcaRegistrationCertificate,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          PdfUploadSection(
            selectedFile: zatcaCertificate,
            onPickFile: onZatcaCertificateChanged,
            onRemoveFile: () {
              onZatcaCertificateChanged(null);
            },
          ),
          SizedBox(height: 24.h),
          
          // Address Verification Section
          _buildSectionHeader(
            context,
            icon: Icons.grid_view_outlined,
            title: localizations.addressVerification,
          ),
          SizedBox(height: 16.h),
          Text(
            localizations.addressProof,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            localizations.uploadValidProof,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            localizations.addressProofHint,
            style: TextStyle(
              color: context.appThemeColors.textTertiary,
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 8.h),
          PdfUploadSection(
            selectedFile: addressProof,
            onPickFile: onAddressProofChanged,
            onRemoveFile: () {
              onAddressProofChanged(null);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, {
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
          child: Icon(
            icon,
            color: AppColors.primary,
            size: 20.sp,
          ),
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

