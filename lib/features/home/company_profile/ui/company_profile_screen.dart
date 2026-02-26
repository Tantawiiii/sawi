import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../../../core/utils/storage_url_helper.dart';
import '../cubit/company_profile_cubit.dart';
import '../models/company_profile_model.dart';

class CompanyProfileScreen extends StatelessWidget {
  const CompanyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          di.sl<CompanyProfileCubit>()..getCompanyProfile(lang: 'en'),
      child: Scaffold(
        backgroundColor: context.appThemeColors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: context.appThemeColors.textPrimary),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            LocalizationProvider.localizationsOf(context).companyProfile,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
          backgroundColor: context.appThemeColors.background,
          elevation: 0,
        ),
        body: BlocBuilder<CompanyProfileCubit, CompanyProfileState>(
          builder: (context, state) {
            if (state is CompanyProfileLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              );
            }

            if (state is CompanyProfileError) {
              final loc = LocalizationProvider.localizationsOf(context);
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64.sp,
                      color: AppColors.error,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      state.message,
                      style: TextStyle(
                        color: context.appThemeColors.textSecondary,
                        fontSize: 16.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    PrimaryButton(
                      title: loc.retry,
                      onPressed: () {
                        context.read<CompanyProfileCubit>().getCompanyProfile();
                      },
                    ),
                  ],
                ),
              );
            }

            if (state is CompanyProfileSuccess) {
              final loc = LocalizationProvider.localizationsOf(context);
              return SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context, state.profile),
                    SizedBox(height: 24.h),
                    _buildBasicInfo(context, loc, state.profile),
                    SizedBox(height: 24.h),
                    _buildAddressInfo(context, loc, state.profile),
                    SizedBox(height: 24.h),
                    _buildOperationalData(context, loc, state.profile),
                    SizedBox(height: 24.h),
                    _buildContactPerson(context, loc, state.profile),
                    SizedBox(height: 24.h),
                    _buildBankingDetails(context, loc, state.profile),
                    SizedBox(height: 24.h),
                    _buildDocuments(context, loc, state.profile),
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, CompanyProfileModel profile) {
    final logoUrl = StorageUrlHelper.getStorageUrl(profile.logoUrl);
    
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.appThemeColors.border),
      ),
      child: Row(
        children: [
          if (logoUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: CachedNetworkImage(
                imageUrl: logoUrl,
                width: 80.w,
                height: 80.w,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: 80.w,
                  height: 80.w,
                  color: context.appThemeColors.surfaceVariant,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  width: 80.w,
                  height: 80.w,
                  color: context.appThemeColors.surfaceVariant,
                  child: Icon(
                    Icons.business,
                    color: context.appThemeColors.textSecondary,
                    size: 40.sp,
                  ),
                ),
              ),
            )
          else
            Container(
              width: 80.w,
              height: 80.w,
              decoration: BoxDecoration(
                color: context.appThemeColors.surfaceVariant,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(
                Icons.business,
                color: context.appThemeColors.textSecondary,
                size: 40.sp,
              ),
            ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.name,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  profile.email,
                  style: TextStyle(
                    color: context.appThemeColors.textSecondary,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  profile.phoneNumber,
                  style: TextStyle(
                    color: context.appThemeColors.textSecondary,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBasicInfo(
      BuildContext context, AppLocalizations loc, CompanyProfileModel profile) {
    return _buildSection(
      context,
      title: loc.basicInformation,
      children: [
        _buildInfoRow(context, 'Unique Identifier', profile.uniqueIdentifier),
        _buildInfoRow(context, 'Tax ID Number', profile.taxIdNumber),
        _buildInfoRow(context,
            'Commercial Registration', profile.commercialRegistrationNumber),
        _buildInfoRow(context, 'Years in Operation', '${profile.yearsInOperation}'),
        _buildInfoRow(context, 'Registration Status', profile.registrationStatus),
        _buildInfoRow(context,
            'Created Invoices', '${profile.createdInvoicesCount}'),
      ],
    );
  }

  Widget _buildAddressInfo(
      BuildContext context, AppLocalizations loc, CompanyProfileModel profile) {
    if (profile.address == null) return const SizedBox.shrink();

    final address = profile.address!;
    return _buildSection(
      context,
      title: loc.address,
      children: [
        if (address.nationalAddress != null)
          _buildInfoRow(context, 'National Address', address.nationalAddress!),
        if (address.streetAddress1 != null)
          _buildInfoRow(context, 'Street Address 1', address.streetAddress1!),
        if (address.streetAddress2 != null)
          _buildInfoRow(context, 'Street Address 2', address.streetAddress2!),
        if (address.city != null)
          _buildInfoRow(context, 'City', address.city!.name),
      ],
    );
  }

  Widget _buildOperationalData(
      BuildContext context, AppLocalizations loc, CompanyProfileModel profile) {
    if (profile.operationalData == null) return const SizedBox.shrink();

    final data = profile.operationalData!;
    return _buildSection(
      context,
      title: loc.operationalData,
      children: [
        if (data.companyType != null)
          _buildInfoRow(context, 'Company Type', data.companyType!.name),
        if (data.businessActivity != null)
          _buildInfoRow(context, 'Business Activity', data.businessActivity!.name),
        if (data.companySize != null)
          _buildInfoRow(context, 'Company Size', data.companySize!.value),
        if (data.revenueRange != null)
          _buildInfoRow(context, 'Revenue Range', data.revenueRange!.value),
      ],
    );
  }

  Widget _buildContactPerson(
      BuildContext context, AppLocalizations loc, CompanyProfileModel profile) {
    if (profile.contactPerson == null) return const SizedBox.shrink();

    final contact = profile.contactPerson!;
    return _buildSection(
      context,
      title: loc.contactPerson,
      children: [
        if (contact.clientNameEn != null)
          _buildInfoRow(context, 'Name (EN)', contact.clientNameEn!),
        if (contact.clientNameAr != null)
          _buildInfoRow(context, 'Name (AR)', contact.clientNameAr!),
        if (contact.nationalIdNumber != null)
          _buildInfoRow(context, 'National ID', contact.nationalIdNumber!),
      ],
    );
  }

  Widget _buildBankingDetails(
      BuildContext context, AppLocalizations loc, CompanyProfileModel profile) {
    if (profile.bankingDetails == null) return const SizedBox.shrink();

    final banking = profile.bankingDetails!;
    return _buildSection(
      context,
      title: loc.bankingInformation,
      children: [
        if (banking.ibanNumber != null)
          _buildInfoRow(context, 'IBAN Number', banking.ibanNumber!),
        if (banking.bankName != null)
          _buildInfoRow(context, 'Bank Name', banking.bankName!),
      ],
    );
  }

  Widget _buildDocuments(
      BuildContext context, AppLocalizations loc, CompanyProfileModel profile) {
    if (profile.documents.isEmpty) return const SizedBox.shrink();

    return _buildSection(
      context,
      title: loc.documents,
      children: profile.documents.map((doc) {
        return _buildDocumentItem(context, doc);
      }).toList(),
    );
  }

  Widget _buildDocumentItem(
      BuildContext context, CompanyDocument document) {
    final fileUrl = StorageUrlHelper.getStorageUrl(document.fileUrl);
    
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surfaceVariant,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: context.appThemeColors.border),
      ),
      child: Row(
        children: [
          Icon(
            Icons.description,
            color: AppColors.primary,
            size: 24.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _formatDocumentType(document.documentType),
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (document.uploadedAt.isNotEmpty)
                  Text(
                    'Uploaded: ${_formatDate(document.uploadedAt)}',
                    style: TextStyle(
                      color: context.appThemeColors.textTertiary,
                      fontSize: 12.sp,
                    ),
                  ),
              ],
            ),
          ),
          if (fileUrl != null)
            IconButton(
              icon: Icon(
                Icons.open_in_new,
                color: AppColors.primary,
                size: 20.sp,
              ),
              onPressed: () => _openDocument(context, fileUrl),
            ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.appThemeColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 16.h),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    final c = context.appThemeColors;
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120.w,
            child: Text(
              label,
              style: TextStyle(
                color: c.textSecondary,
                fontSize: 14.sp,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: c.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDocumentType(String type) {
    return type
        .split('_')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  Future<void> _openDocument(BuildContext context, String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${LocalizationProvider.localizationsOf(context).cannotOpenDocument}: $url'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${LocalizationProvider.localizationsOf(context).errorOpeningDocument}: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}

