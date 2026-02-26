import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
import '../../../core/shared/widgets/primary_button.dart';
import '../../../core/utils/toast_utils.dart';
import 'cubit/forget_password_cubit.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final _formKey = GlobalKey<FormState>();
  final _emailOrPhoneController = TextEditingController();

  @override
  void dispose() {
    _emailOrPhoneController.dispose();
    super.dispose();
  }

  void _onVerify(BuildContext context) {
    if (_formKey.currentState?.validate() ?? false) {
      final email = _emailOrPhoneController.text.trim();
      context.read<ForgetPasswordCubit>().sendOtp(email: email);
    }
  }

  void _onBackToLogin() {
    Navigator.pushNamed(context, AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<ForgetPasswordCubit>(),
      child: BlocListener<ForgetPasswordCubit, ForgetPasswordState>(
        listener: (context, state) {
          if (state is ForgetPasswordSuccess) {
            context.showSuccessToast(state.message);
            Navigator.pushNamed(
              context,
              AppRoutes.newPassword,
              arguments: _emailOrPhoneController.text.trim(),
            );
          } else if (state is ForgetPasswordError) {
            context.showErrorToast(state.message);
          }
        },
        child: _buildForgetPasswordForm(),
      ),
    );
  }

  Widget _buildForgetPasswordForm() {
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
                        AppAssets.phishingHookPasswordLock,
                        height: 190.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                    SizedBox(height: 22.h),
                    Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              currentLocalizations.forgetPasswordTitle,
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
                            // Subtitle
                            Text(
                              currentLocalizations.forgetPasswordSubtitle,
                              style: TextStyle(
                                color: context.appThemeColors.textSecondary,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w400,
                                letterSpacing: -0.2,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 32.h),
                            // Form
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  currentLocalizations.emailOrPhone,
                                  style: TextStyle(
                                    color: context.appThemeColors.textPrimary,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                AppTextField(
                                  controller: _emailOrPhoneController,
                                  hint: currentLocalizations.emailOrPhoneHint,
                                  leadingIcon: Icons.person_outline,
                                  keyboardType: TextInputType.emailAddress,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return currentLocalizations.pleaseEnterEmailOrPhone;
                                    }
                                    final emailRegex = RegExp(
                                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                                    );
                                    final phoneRegex = RegExp(r'^[0-9]{10,}$');
                                    if (!emailRegex.hasMatch(value) &&
                                        !phoneRegex.hasMatch(
                                          value.replaceAll(' ', ''),
                                        )) {
                                      return currentLocalizations.pleaseEnterValidEmailOrPhone;
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 32.h),
                                BlocBuilder<
                                  ForgetPasswordCubit,
                                  ForgetPasswordState
                                >(
                                  builder: (context, state) {
                                    return PrimaryButton(
                                      title: currentLocalizations.verify,
                                      onPressed: state is ForgetPasswordLoading
                                          ? null
                                          : () => _onVerify(context),
                                      isLoading: state is ForgetPasswordLoading,
                                      backgroundColor: const Color(0xFF2020FF),
                                      foregroundColor: AppColors.textOnPrimary,
                                      borderRadius: 16.r,
                                      trailingIcon: Icons.arrow_forward,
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
