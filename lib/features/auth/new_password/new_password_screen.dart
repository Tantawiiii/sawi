import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constant/app_assets.dart';
import '../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../core/di/inject.dart' as di;
import '../../../core/localization/app_localizations.dart';
import '../../../core/localization/localization_provider.dart';
import '../../../core/localization/localization_service.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/shared/widgets/app_text_field.dart';
import '../../../core/shared/widgets/liquid_glass_button.dart';
import '../../../core/shared/widgets/otp_input_field.dart';
import '../../../core/shared/widgets/primary_button.dart';
import '../../../core/utils/toast_utils.dart';
import 'cubit/reset_password_cubit.dart';

class NewPasswordScreen extends StatefulWidget {
  final String email;

  const NewPasswordScreen({super.key, required this.email});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String _otp = '';

  @override
  void dispose() {
    _otpController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSave(BuildContext context, AppLocalizations localizations) {
    if (_formKey.currentState?.validate() ?? false) {
      if (_otp.length != 6) {
        context.showErrorToast(localizations.pleaseEnterOtp);
        return;
      }
      context.read<ResetPasswordCubit>().resetPassword(
        email: widget.email,
        otp: _otp,
        password: _newPasswordController.text,
        passwordConfirmation: _confirmPasswordController.text,
      );
    }
  }

  void _onBackToLogin() {
    Navigator.pushNamed(context, AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<ResetPasswordCubit>(),
      child: BlocListener<ResetPasswordCubit, ResetPasswordState>(
        listener: (context, state) {
          if (state is ResetPasswordSuccess) {
            context.showSuccessToast(state.message);
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.login,
              (route) => false,
            );
          } else if (state is ResetPasswordError) {
            context.showErrorToast(state.message);
          }
        },
        child: _buildNewPasswordForm(),
      ),
    );
  }

  Widget _buildNewPasswordForm() {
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
          child: Scaffold(
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(
                        AppAssets.cybersecurityPasswordAuth,
                        height: 160.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                    SizedBox(height: 42.h),
                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            currentLocalizations.newPasswordTitle,
                            style: TextStyle(
                              color: context.appThemeColors.textPrimary,
                              fontSize: 32.sp,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              height: 1.2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            currentLocalizations.newPasswordSubtitle,
                            style: TextStyle(
                              color: context.appThemeColors.textSecondary,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 12.h),
                          Center(
                            child: SizedBox(
                              width: 100.w,
                              height: 58.h,
                              child: SvgPicture.asset(AppAssets.newPassAvatarSvg),
                            ),
                          ),
                          SizedBox(height: 14.h),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                currentLocalizations.otp,
                                style: TextStyle(
                                  color: context.appThemeColors.textPrimary,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              OtpInputField(
                                length: 6,
                                onChanged: (value) {
                                  setState(() {
                                    _otp = value;
                                  });
                                },
                                onCompleted: (value) {
                                  setState(() {
                                    _otp = value;
                                  });
                                },
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                currentLocalizations.newPassword,
                                style: TextStyle(
                                  color: context.appThemeColors.textPrimary,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              AppTextField(
                                controller: _newPasswordController,
                                hint: currentLocalizations.newPasswordHint,
                                svgAsset: AppAssets.keySvg,
                                obscure: true,
                                obscurable: true,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return currentLocalizations.pleaseEnterNewPassword;
                                  }
                                  if (value.length < 6) {
                                    return currentLocalizations.passwordMinLength;
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                currentLocalizations.confirmNewPassword,
                                style: TextStyle(
                                  color: context.appThemeColors.textPrimary,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              AppTextField(
                                controller: _confirmPasswordController,
                                hint: currentLocalizations.confirmNewPasswordHint,
                                svgAsset: AppAssets.keySvg,
                                obscure: true,
                                obscurable: true,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return currentLocalizations.pleaseConfirmPassword;
                                  }
                                  if (value != _newPasswordController.text) {
                                    return currentLocalizations.passwordsDoNotMatch;
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 32.h),
                              BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
                                builder: (context, state) {
                                  return PrimaryButton(
                                    title: currentLocalizations.save,
                                    onPressed: state is ResetPasswordLoading
                                        ? null
                                        : () => _onSave(context, currentLocalizations),
                                    isLoading: state is ResetPasswordLoading,
                                    backgroundColor: const Color(0xFF2020FF),
                                    foregroundColor: AppColors.textOnPrimary,
                                    borderRadius: 16.r,
                                    trailingIcon: Icons.check,
                                  );
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: 24.h),
                          // Buttons
                          Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Divider(
                                      color: context.appThemeColors.textTertiary.withOpacity(
                                        0.3,
                                      ),
                                      thickness: 1,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16.w,
                                    ),
                                    child: Text(
                                      currentLocalizations.or,
                                      style: TextStyle(
                                        color: context.appThemeColors.textTertiary,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color: context.appThemeColors.textTertiary.withOpacity(
                                        0.3,
                                      ),
                                      thickness: 1,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 24.h),
                              LiquidGlassButton(
                                title: currentLocalizations.backToNormalLogin,
                                onPressed: _onBackToLogin,
                                borderRadius: 16.r,
                                leadingSvgAsset: AppAssets.backSvg,
                              ),
                            ],
                          ),
                          SizedBox(height: 40.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
