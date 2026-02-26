import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';

class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.companyNameArabic,
    required this.companyNameEnglish,
    required this.telephone,
    required this.companyType,
    required this.businessActivity,
    required this.yearsInOperation,
    required this.companyAddress,
    required this.companySize,
    required this.revenue,
    required this.commercialRegistrationNumber,
    required this.taxIdNumber,
    required this.authorizedPersonFullName,
    required this.authorizedPersonNationalId,
    required this.bankName,
    required this.ibanNumber,
    required this.hasLogo,
    required this.hasCommercialRegistrationCertificate,
    required this.hasZatcaCertificate,
    required this.hasAddressProof,
    required this.hasAuthorizationLetter,
    required this.hasIbanCertificate,
  });

  final String companyNameArabic;
  final String companyNameEnglish;
  final String telephone;
  final String? companyType;
  final String businessActivity;
  final String yearsInOperation;
  final String companyAddress;
  final String? companySize;
  final String? revenue;
  final String commercialRegistrationNumber;
  final String taxIdNumber;
  final String authorizedPersonFullName;
  final String authorizedPersonNationalId;
  final String? bankName;
  final String ibanNumber;
  final bool hasLogo;
  final bool hasCommercialRegistrationCertificate;
  final bool hasZatcaCertificate;
  final bool hasAddressProof;
  final bool hasAuthorizationLetter;
  final bool hasIbanCertificate;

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
          // Section Header
          _buildSectionHeader(
            context,
            icon: Icons.grid_view_outlined,
            title: localizations.reviewInformation,
          ),
          SizedBox(height: 16.h),
          Text(
            localizations.reviewSubtitle,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 24.h),

          // Company Information Section
          _buildReviewSection(
            title: localizations.stepCompany,
            items: [
              _buildReviewItem(context, localizations.reviewCompanyNameArabic, companyNameArabic),
              _buildReviewItem(context, localizations.reviewCompanyNameEnglish, companyNameEnglish),
              _buildReviewItem(context, localizations.reviewTelephone, telephone),
              _buildReviewItem(context, localizations.reviewCompanyType, companyType ?? localizations.notProvided),
              _buildReviewItem(context, localizations.reviewBusinessActivity, businessActivity),
              _buildReviewItem(context, localizations.reviewYearsInOperation, yearsInOperation),
              _buildReviewItem(context, localizations.reviewCompanyAddress, companyAddress),
              _buildReviewItem(context, localizations.reviewCompanySize, companySize ?? localizations.notProvided),
              _buildReviewItem(context, localizations.reviewRevenue, revenue ?? localizations.notProvided),
              _buildReviewItem(context, localizations.reviewCompanyLogo, hasLogo ? localizations.uploaded : localizations.notUploaded),
            ],
          ),
          SizedBox(height: 20.h),

          // Legal Information Section
          _buildReviewSection(
            title: localizations.stepLegal,
            items: [
              _buildReviewItem(context, localizations.reviewCommercialRegistrationNumber, commercialRegistrationNumber),
              _buildReviewItem(context, localizations.reviewCommercialRegistrationCertificate, hasCommercialRegistrationCertificate ? localizations.uploaded : localizations.notUploaded),
              _buildReviewItem(context, localizations.reviewTaxIdNumber, taxIdNumber),
              _buildReviewItem(context, localizations.reviewZatcaCertificate, hasZatcaCertificate ? localizations.uploaded : localizations.notUploaded),
              _buildReviewItem(context, localizations.reviewAddressProof, hasAddressProof ? localizations.uploaded : localizations.notUploaded),
            ],
          ),
          SizedBox(height: 20.h),

          // Authorization Information Section
          _buildReviewSection(
            title: localizations.stepAuth,
            items: [
              _buildReviewItem(context, localizations.reviewAuthorizedPersonFullName, authorizedPersonFullName),
              _buildReviewItem(context, localizations.reviewAuthorizedPersonNationalId, authorizedPersonNationalId),
              _buildReviewItem(context, localizations.reviewAuthorizationLetter, hasAuthorizationLetter ? localizations.uploaded : localizations.notUploaded),
            ],
          ),
          SizedBox(height: 20.h),

          // Banking Information Section
          _buildReviewSection(
            title: localizations.stepBank,
            items: [
              _buildReviewItem(context, localizations.reviewBankName, bankName ?? localizations.notProvided),
              _buildReviewItem(context, localizations.reviewIbanNumber, ibanNumber),
              _buildReviewItem(context, localizations.reviewIbanCertificate, hasIbanCertificate ? localizations.uploaded : localizations.notUploaded),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, {required IconData icon, required String title}) {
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

  Widget _buildReviewSection({
    required String title,
    required List<Widget> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 12.h),
        ...items,
      ],
    );
  }

  Widget _buildReviewItem(BuildContext context, String label, String value) {
    final c = context.appThemeColors;
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                color: c.textSecondary,
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                color: c.textPrimary,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
