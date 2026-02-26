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
import '../../../core/shared/widgets/liquid_glass_button.dart';
import '../../../core/shared/widgets/otp_input_field.dart';
import '../../../core/shared/widgets/primary_button.dart';
import '../../../core/utils/toast_utils.dart';
import 'cubit/mfa_cubit.dart';

class MfaScreen extends StatefulWidget {
  const MfaScreen({super.key});

  @override
  State<MfaScreen> createState() => _MfaScreenState();
}

class _MfaScreenState extends State<MfaScreen> {
  late String _selectedMethod;
  late List<String> _methods;
  String _otpCode = '';
  
  @override
  void initState() {
    super.initState();
    final localizationService = di.sl<LocalizationService>();
    final localizations = AppLocalizations(localizationService.currentLanguage);
    _selectedMethod = localizations.smsOtp;
    _methods = [
      localizations.smsOtp,
      localizations.emailOtp,
      localizations.authenticatorApp,
    ];
  }

  void _onVerifyAndSignIn(BuildContext context) {
    if (_otpCode.length == 5) {
      context.read<MfaCubit>().verify2FA(code: _otpCode);
    }
  }

  void _onBackToLogin() {
    Navigator.pushNamed(context, AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<MfaCubit>(),
      child: BlocListener<MfaCubit, MfaState>(
        listener: (context, state) {
          if (state is MfaSuccess) {
            context.showSuccessToast(state.loginResponse.message);
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.home,
              (route) => false,
            );
          } else if (state is MfaError) {
            context.showErrorToast(state.message);
          }
        },
        child: _buildMfaForm(),
      ),
    );
  }

  Widget _buildMfaForm() {
    final localizationService = di.sl<LocalizationService>();
    
    return ListenableBuilder(
      listenable: localizationService,
      builder: (context, _) {
        final currentLocalizations = AppLocalizations(
          localizationService.currentLanguage,
        );
        
        // Update methods list when language changes
        _methods = [
          currentLocalizations.smsOtp,
          currentLocalizations.emailOtp,
          currentLocalizations.authenticatorApp,
        ];
        if (!_methods.contains(_selectedMethod)) {
          _selectedMethod = _methods[0];
        }
        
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
                        AppAssets.businessCommunication,
                        height: 190.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 22.h),
                        Text(
                          currentLocalizations.mfaTitle,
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
                          currentLocalizations.mfaSubtitle,
                          style: TextStyle(
                            color: context.appThemeColors.textSecondary,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w400,
                            letterSpacing: -0.2,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 32.h),
                        // Authentication Method Dropdown
                        Container(
                          decoration: BoxDecoration(
                            color: context.appThemeColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(14.r),
                            border: Border.all(
                              color: context.appThemeColors.border,
                              width: 1.5,
                            ),
                          ),
                          child: DropdownButtonFormField<String>(
                            value: _selectedMethod,
                            decoration: InputDecoration(
                              prefixIcon: Padding(
                                padding: EdgeInsets.all(12.w),
                                child: Icon(
                                  Icons.description_outlined,
                                  color: context.appThemeColors.textSecondary,
                                  size: 22.sp,
                                ),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 16.h,
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                            ),
                            dropdownColor: context.appThemeColors.surfaceVariant,
                            style: TextStyle(
                              color: context.appThemeColors.textPrimary,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            icon: Icon(
                              Icons.keyboard_arrow_down,
                              color: context.appThemeColors.textSecondary,
                              size: 24.sp,
                            ),
                            items: _methods.map((String method) {
                              return DropdownMenuItem<String>(
                                value: method,
                                child: Text(method),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() {
                                  _selectedMethod = newValue;
                                });
                              }
                            },
                          ),
                        ),
                        SizedBox(height: 32.h),
                        // Enter SMS Code Label
                        Text(
                          currentLocalizations.enterSmsCode,
                          style: TextStyle(
                            color: context.appThemeColors.textPrimary,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.2,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        // OTP Input
                        OtpInputField(
                          length: 5,
                          onChanged: (value) {
                            setState(() {
                              _otpCode = value;
                            });
                          },
                          onCompleted: (value) {
                            setState(() {
                              _otpCode = value;
                            });
                          },
                        ),
                        SizedBox(height: 32.h),
                        // Verify & Sign In Button
                        BlocBuilder<MfaCubit, MfaState>(
                          builder: (context, state) {
                            return PrimaryButton(
                              title: currentLocalizations.verifyAndSignIn,
                              onPressed:
                                  state is MfaLoading || _otpCode.length != 5
                                  ? null
                                  : () => _onVerifyAndSignIn(context),
                              isLoading: state is MfaLoading,
                              backgroundColor: const Color(0xFF2020FF),
                              foregroundColor: AppColors.textOnPrimary,
                              borderRadius: 16.r,
                              trailingIcon: Icons.arrow_forward,
                            );
                          },
                        ),
                        SizedBox(height: 24.h),
                        // Or Divider
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: context.appThemeColors.textTertiary.withOpacity(0.3),
                                thickness: 1,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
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
                                color: context.appThemeColors.textTertiary.withOpacity(0.3),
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
                        SizedBox(height: 40.h),
                      ],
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
