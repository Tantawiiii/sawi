import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/di/inject.dart' as di;
import '../../../../../core/localization/app_localizations.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../../../../../core/localization/localization_service.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/shared/widgets/otp_input_field.dart';
import '../../../../../core/shared/widgets/primary_button.dart';
import '../../../../../core/utils/toast_utils.dart';
import '../../../mfa/cubit/mfa_cubit.dart';

class TwoFactorDialog extends StatefulWidget {
  const TwoFactorDialog({super.key});

  @override
  State<TwoFactorDialog> createState() => _TwoFactorDialogState();
}

class _TwoFactorDialogState extends State<TwoFactorDialog> {
  String _otpCode = '';

  void _onVerify(BuildContext context) {
    if (_otpCode.length == 5) {
      context.read<MfaCubit>().verify2FA(code: _otpCode);
    }
  }

  void _onCancel(BuildContext context) {
    Navigator.of(context).pop();
  }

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
          child: BlocProvider(
            create: (context) => di.sl<MfaCubit>(),
            child: BlocListener<MfaCubit, MfaState>(
              listener: (context, state) {
                if (state is MfaSuccess) {
                  context.showSuccessToast(state.loginResponse.message);
                  Navigator.of(context, rootNavigator: true)
                      .pushNamedAndRemoveUntil(
                    AppRoutes.home,
                    (route) => false,
                  );
                } else if (state is MfaError) {
                  context.showErrorToast(state.message);
                }
              },
              child: Dialog(
                backgroundColor: context.appThemeColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(24.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            currentLocalizations.mfaTitle,
                            style: TextStyle(
                              color: context.appThemeColors.textPrimary,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          IconButton(
                            onPressed: () => _onCancel(context),
                            icon: Icon(
                              Icons.close,
                              color: context.appThemeColors.textSecondary,
                              size: 24.sp,
                            ),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        currentLocalizations.enterSmsCode,
                        style: TextStyle(
                          color: context.appThemeColors.textSecondary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      OtpInputField(
                        length: 5,
                        onChanged: (value) {
                          setState(() => _otpCode = value);
                        },
                        onCompleted: (value) {
                          setState(() => _otpCode = value);
                        },
                      ),
                      SizedBox(height: 24.h),
                      BlocBuilder<MfaCubit, MfaState>(
                        builder: (context, state) {
                          return PrimaryButton(
                            title: currentLocalizations.verifyAndSignIn,
                            onPressed: state is MfaLoading || _otpCode.length != 5
                                ? null
                                : () => _onVerify(context),
                            isLoading: state is MfaLoading,
                            backgroundColor: const Color(0xFF2020FF),
                            foregroundColor: AppColors.textOnPrimary,
                            borderRadius: 16.r,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
