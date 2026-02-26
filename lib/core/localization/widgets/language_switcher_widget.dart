import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../core/localization/app_language.dart';
import '../../../core/localization/localization_provider.dart';
import '../../../core/localization/localization_service.dart';

class LanguageSwitcherWidget extends StatelessWidget {
  final bool isCompact;

  const LanguageSwitcherWidget({
    super.key,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final localizationService = LocalizationProvider.serviceOf(context);
    final currentLanguage = localizationService.currentLanguage;

    if (isCompact) {
      return GestureDetector(
        onTap: () => _showLanguageDialog(context, localizationService),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: context.appThemeColors.surfaceVariant,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: context.appThemeColors.border.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.language,
                size: 18.sp,
                color: context.appThemeColors.textPrimary,
              ),
              SizedBox(width: 6.w),
              Text(
                currentLanguage == AppLanguage.en
                    ? LocalizationProvider.localizationsOf(context).enShort
                    : LocalizationProvider.localizationsOf(context).arShort,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () => _showLanguageDialog(context, localizationService),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: context.appThemeColors.surfaceVariant,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: context.appThemeColors.border.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.language,
              color: context.appThemeColors.textPrimary,
              size: 24.sp,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    LocalizationProvider.localizationsOf(context).language,
                    style: TextStyle(
                      color: context.appThemeColors.textSecondary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    currentLanguage == AppLanguage.en
                        ? LocalizationProvider.localizationsOf(context).english
                        : LocalizationProvider.localizationsOf(context).arabic,
                    style: TextStyle(
                      color: context.appThemeColors.textPrimary,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: context.appThemeColors.textSecondary,
              size: 20.sp,
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(
    BuildContext context,
    LocalizationService localizationService,
  ) {
    final localizations = LocalizationProvider.localizationsOf(context);
    final currentLanguage = localizationService.currentLanguage;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: context.appThemeColors.surface,
        title: Text(
          localizations.selectLanguage,
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<AppLanguage>(
              title: Text(
                localizations.english,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 16.sp,
                ),
              ),
              subtitle: Text(
                localizations.english,
                style: TextStyle(
                  color: context.appThemeColors.textTertiary,
                  fontSize: 12.sp,
                ),
              ),
              value: AppLanguage.en,
              groupValue: currentLanguage,
              onChanged: (value) {
                if (value != null) {
                  localizationService.setLanguage(value);
                  Navigator.of(dialogContext).pop();
                }
              },
              activeColor: AppColors.secondary,
            ),
            RadioListTile<AppLanguage>(
              title: Text(
                localizations.arabic,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 16.sp,
                ),
              ),
              subtitle: Text(
                localizations.arabic,
                style: TextStyle(
                  color: context.appThemeColors.textTertiary,
                  fontSize: 12.sp,
                ),
              ),
              value: AppLanguage.ar,
              groupValue: currentLanguage,
              onChanged: (value) {
                if (value != null) {
                  localizationService.setLanguage(value);
                  Navigator.of(dialogContext).pop();
                }
              },
              activeColor: AppColors.secondary,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              localizations.cancel,
              style: TextStyle(color: context.appThemeColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

