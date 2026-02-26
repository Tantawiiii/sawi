import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_assets.dart';
import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/localization/localization_service.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/shared/widgets/app_text_field.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../../../core/utils/toast_utils.dart';
import '../cubit/login_cubit.dart';
import 'widgets/two_factor_dialog.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignIn(BuildContext context) {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<LoginCubit>().login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
    }
  }

  void _onForgotPassword() {
    Navigator.pushNamed(context, AppRoutes.forgetPassword);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<LoginCubit>(),
      child: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            context.showSuccessToast(state.loginResponse.message);
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.home,
              (route) => false,
            );
          } else if (state is LoginRequires2FA) {
            showDialog<void>(
              context: context,
              barrierDismissible: false,
              builder: (_) => const TwoFactorDialog(),
            );
          } else if (state is LoginError) {
            context.showErrorToast(state.message);
          }
        },
        child: _buildLoginForm(),
      ),
    );
  }

  Widget _buildLoginForm() {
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
                    SizedBox(height: 20.h),
                    Center(
                      child: Image.asset(
                        AppAssets.welcomeBackLogin,
                        height: 183.h,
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
                            currentLocalizations.welcomeBack,
                            style: TextStyle(
                              color: context.appThemeColors.textPrimary,
                              fontSize: 32.sp,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              height: 1.2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            currentLocalizations.welcomeBackSubtitle,
                            style: TextStyle(
                              color: context.appThemeColors.textSecondary,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 14.h),
                          // Form Fields
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                currentLocalizations.email,
                                style: TextStyle(
                                  color: context.appThemeColors.textPrimary,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              AppTextField(
                                controller: _emailController,
                                hint: currentLocalizations.email,
                                leadingIcon: Icons.person_outline,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return currentLocalizations
                                        .pleaseEnterUsername;
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                currentLocalizations.password,
                                style: TextStyle(
                                  color: context.appThemeColors.textPrimary,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              AppTextField(
                                controller: _passwordController,
                                hint: currentLocalizations.password,
                                svgAsset: AppAssets.keySvg,
                                obscure: true,
                                obscurable: true,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return currentLocalizations
                                        .pleaseEnterPassword;
                                  }
                                  if (value.length < 6) {
                                    return currentLocalizations
                                        .passwordMinLength;
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 12.h),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: _onForgotPassword,
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Bounce(
                                    onTap: () => Navigator.pushNamed(
                                      context,
                                      AppRoutes.forgetPassword,
                                    ),
                                    child: Text(
                                      currentLocalizations.forgotPassword,
                                      style: TextStyle(
                                        color: context.appThemeColors.textPrimary,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 22.h),
                              BlocBuilder<LoginCubit, LoginState>(
                                builder: (context, state) {
                                  return PrimaryButton(
                                    title: currentLocalizations.signIn,
                                    onPressed: state is LoginLoading
                                        ? null
                                        : () => _onSignIn(context),
                                    isLoading: state is LoginLoading,
                                    backgroundColor: const Color(0xFF2020FF),
                                    foregroundColor: AppColors.textOnPrimary,
                                    borderRadius: 16.r,
                                  );
                                },
                              ),
                            ],
                          ),
                          // SizedBox(height: 24.h),
                          // Column(
                          //   children: [
                          //     Row(
                          //       children: [
                          //         Expanded(
                          //           child: Divider(
                          //             color: context.appThemeColors.textTertiary.withOpacity(
                          //               0.3,
                          //             ),
                          //             thickness: 1,
                          //           ),
                          //         ),
                          //         Padding(
                          //           padding: EdgeInsets.symmetric(
                          //             horizontal: 16.w,
                          //           ),
                          //           child: Text(
                          //             currentLocalizations.orContinueWith,
                          //             style: TextStyle(
                          //               color: context.appThemeColors.textTertiary,
                          //               fontSize: 14.sp,
                          //               fontWeight: FontWeight.w400,
                          //             ),
                          //           ),
                          //         ),
                          //         Expanded(
                          //           child: Divider(
                          //             color: context.appThemeColors.textTertiary.withOpacity(
                          //               0.3,
                          //             ),
                          //             thickness: 1,
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //     SizedBox(height: 24.h),
                          //     LiquidGlassButton(
                          //       title: currentLocalizations.useMfa,
                          //       onPressed: _onUseMfa,
                          //       borderRadius: 16.r,
                          //     ),
                          //   ],
                          // ),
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
