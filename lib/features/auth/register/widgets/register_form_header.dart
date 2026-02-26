import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_assets.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/localization/localization_service.dart';
import '../../../../core/localization/widgets/language_switcher_widget.dart';
import 'register_progress_indicator.dart';

class RegisterFormHeader extends StatelessWidget {
  const RegisterFormHeader({
    super.key,
    required this.currentStep,
    required this.onStepTap,
  });

  final int currentStep;
  final ValueChanged<int> onStepTap;

  @override
  Widget build(BuildContext context) {
    final localizationService = di.sl<LocalizationService>();

    return ListenableBuilder(
      listenable: localizationService,
      builder: (context, _) {
        final currentLocalizations = AppLocalizations(
          localizationService.currentLanguage,
        );

        return LocalizationProvider(
          service: localizationService,
          localizations: currentLocalizations,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      AppAssets.sawiLogo,
                      height: 30.h,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(width: 34.h),
                    const LanguageSwitcherWidget(isCompact: true),
                  ],
                ),

                SizedBox(height: 12.h),
                if (currentStep != 5)
                  RegisterProgressIndicator(
                    currentStep: currentStep,
                    onStepTap: onStepTap,
                  ),
                SizedBox(height: 24.h),
                if (currentStep != 5)
                  Text(
                    currentStep == 4
                        ? currentLocalizations.reviewWelcomeSubtitle
                        : currentLocalizations.registerSubtitle,
                    style: TextStyle(
                      color: context.appThemeColors.textSecondary,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
