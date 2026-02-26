import 'dart:io';

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_assets.dart';
import '../../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';
import '../../../../../../core/shared/widgets/primary_button.dart';

class CompanyLogoSectionWidget extends StatelessWidget {
  const CompanyLogoSectionWidget({
    super.key,
    required this.selectedLogo,
    required this.onPickLogo,
    required this.onRemoveLogo,
    this.logoNetworkUrl,
  });

  final File? selectedLogo;
  /// Full URL for company logo from API (e.g. storage base + logo_url path).
  final String? logoNetworkUrl;
  final VoidCallback onPickLogo;
  final VoidCallback onRemoveLogo;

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
          Text(
            loc.companyLogo,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            loc.uploadLogoOptional,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Bounce(
                  onTap: onPickLogo,
                  child: Container(
                    height: 120.h,
                    decoration: BoxDecoration(
                      color: context.appThemeColors.surfaceVariant,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: context.appThemeColors.border,
                        width: 1,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: selectedLogo != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(14.r),
                            child: Stack(
                              children: [
                                Image.file(
                                  selectedLogo!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                                Positioned(
                                  top: 8.h,
                                  right: 8.w,
                                  child: Bounce(
                                    onTap: onRemoveLogo,
                                    child: Container(
                                      padding: EdgeInsets.all(4.w),
                                      decoration: BoxDecoration(
                                        color: AppColors.error.withOpacity(0.8),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.close,
                                        color: context.appThemeColors.textPrimary,
                                        size: 16.sp,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : logoNetworkUrl != null && logoNetworkUrl!.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(14.r),
                                child: Image.network(
                                  logoNetworkUrl!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                  errorBuilder: (_, __, ___) => Center(
                                    child: Image.asset(
                                      AppAssets.uploadImage,
                                      width: 48.w,
                                      height: 48.h,
                                    ),
                                  ),
                                ),
                              )
                            : Center(
                                child: Image.asset(
                                  AppAssets.uploadImage,
                                  width: 48.w,
                                  height: 48.h,
                                ),
                              ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                flex: 2,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    PrimaryButton(
                      title: loc.uploadLogo,
                      onPressed: onPickLogo,
                      leadingIcon: Icons.upload,
                      backgroundColor: AppColors.secondary,
                      height: 48.h,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      loc.logoUploadInstructions,
                      style: TextStyle(
                        color: context.appThemeColors.textTertiary,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

