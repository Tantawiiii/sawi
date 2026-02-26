import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_assets.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/liquid_glass_button.dart';
import '../../../../core/shared/widgets/primary_button.dart';

class RegisterFormButtons extends StatelessWidget {
  const RegisterFormButtons({
    super.key,
    required this.onBack,
    required this.onContinue,
    required this.isLoading,
  });

  final VoidCallback onBack;
  final VoidCallback onContinue;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    
    return Row(
      children: [
        Expanded(
          child: LiquidGlassButton(
            title: localizations.back,
            onPressed: onBack,
            borderRadius: 16.r,
            leadingSvgAsset: AppAssets.backSvg,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: PrimaryButton(
            title: localizations.next,
            onPressed: onContinue,
            isLoading: isLoading,
            backgroundColor: const Color(0xFF2020FF),
            foregroundColor: AppColors.textOnPrimary,
            borderRadius: 16.r,
            trailingSvgAsset: AppAssets.nextSvg,
          ),
        ),
      ],
    );
  }
}

