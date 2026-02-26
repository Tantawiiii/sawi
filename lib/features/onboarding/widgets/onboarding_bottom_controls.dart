import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../core/localization/localization_provider.dart';
import '../../../core/shared/widgets/primary_button.dart';
import 'onboarding_page_dots.dart';

class OnboardingBottomControls extends StatelessWidget {
  const OnboardingBottomControls({
    super.key,
    required this.currentIndex,
    required this.pageCount,
    required this.isLastPage,
    required this.onNext,
    required this.onSkip,
  });

  final int currentIndex;
  final int pageCount;
  final bool isLastPage;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position:
                Tween<Offset>(
                  begin: const Offset(0, 0.1),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeOut),
                ),
            child: child,
          ),
        );
      },
      child: Padding(
        key: ValueKey<bool>(isLastPage),
        padding: EdgeInsets.only(bottom: 24.h, top: 8.h),
        child: isLastPage
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      OnboardingPageDots(
                        currentIndex: currentIndex,
                        pageCount: pageCount,
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Center(
                    child: PrimaryButton(
                      title: localizations.getStarted,
                      onPressed: onNext,
                      backgroundColor: AppColors.secondary,
                      foregroundColor: AppColors.textOnPrimary,
                      height: null,
                      borderRadius: 28.r,
                    ),
                  ),
                ],
              )
            : Row(
                children: [
                  TextButton(
                    onPressed: onSkip,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 12.h,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      localizations.skip,
                      style: TextStyle(
                        color: context.appThemeColors.textPrimary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  OnboardingPageDots(
                    currentIndex: currentIndex,
                    pageCount: pageCount,
                  ),
                  const Spacer(),
                  PrimaryButton(
                    title: localizations.next,
                    onPressed: onNext,
                    backgroundColor: AppColors.buttonLight,
                    foregroundColor: AppColors.buttonLightText,
                    height: null,
                    borderRadius: 28.r,
                  ),
                ],
              ),
      ),
    );
  }
}
