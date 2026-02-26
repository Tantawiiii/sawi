import 'dart:io';

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sawi/core/constant/app_assets.dart';
import 'package:sawi/core/shared/widgets/primary_button.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';

class LogoUploadSection extends StatelessWidget {
  const LogoUploadSection({
    super.key,
    required this.selectedLogo,
    required this.onPickLogo,
    required this.onRemoveLogo,
  });

  final File? selectedLogo;
  final VoidCallback onPickLogo;
  final VoidCallback onRemoveLogo;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: Bounce(
            onTap: onPickLogo,
            child: selectedLogo != null
                ? SizedBox(
                    height: 120.h,
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14.r),
                          child: Image.file(selectedLogo!, fit: BoxFit.cover),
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
                : SizedBox(
                    height: 120.h,
                    child: Center(
                      child: Image.asset(
                        AppAssets.uploadImage,
                        width: 100.w,
                        height: 100.h,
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
                title: localizations.uploadLogo,
                onPressed: onPickLogo,
                leadingIcon: Icons.upload,
                backgroundColor: AppColors.secondary,
              ),
              SizedBox(height: 8.h),
              Text(
                localizations.logoUploadInstructions,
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
    );
  }
}
