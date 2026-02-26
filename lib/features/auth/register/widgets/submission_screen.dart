import 'package:flutter/material.dart';

import '../../../../core/shared/widgets/primary_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_assets.dart';
import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../cubit/register_cubit.dart';

class SubmissionScreen extends StatelessWidget {
  const SubmissionScreen({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.registerResponse.message),
              backgroundColor: AppColors.success,
            ),
          );
          Future.delayed(const Duration(seconds: 1), () {
            if (context.mounted) {
              Navigator.of(context).popUntil((route) => route.isFirst);
            }
          });
        }
      },
      child: BlocBuilder<RegisterCubit, RegisterState>(
        builder: (context, state) {
          final isLoading = state is RegisterLoading;

          return Container(
            padding: EdgeInsets.all(24.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Center(
                    child: Image.asset(
                      AppAssets.getStarted,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: 32.h),
                if (isLoading)
                  Column(
                    children: [
                      CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        LocalizationProvider.localizationsOf(
                          context,
                        ).uploadingFiles,
                        style: TextStyle(
                          color: context.appThemeColors.textSecondary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  )
                else if (state is RegisterSuccess)
                  Column(
                    children: [
                      Icon(
                        Icons.check_circle,
                        color: AppColors.success,
                        size: 48.sp,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        LocalizationProvider.localizationsOf(
                          context,
                        ).registrationSuccessful,
                        style: TextStyle(
                          color: AppColors.success,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                else if (state is RegisterError)
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: AppColors.error,
                            size: 48.sp,
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            state.message,
                            style: TextStyle(
                              color: AppColors.error,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          if (state.fieldErrors != null &&
                              state.fieldErrors!.isNotEmpty) ...[
                            SizedBox(height: 24.h),
                            Container(
                              padding: EdgeInsets.all(16.w),
                              decoration: BoxDecoration(
                                color: AppColors.error.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: AppColors.error.withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    LocalizationProvider.localizationsOf(
                                      context,
                                    ).pleaseCorrectTheFollowingErrors,
                                    style: TextStyle(
                                      color: AppColors.error,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  ...state.fieldErrors!.entries.map((entry) {
                                    return Padding(
                                      padding: EdgeInsets.only(bottom: 8.h),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Icon(
                                            Icons.circle,
                                            size: 6.sp,
                                            color: AppColors.error,
                                          ),
                                          SizedBox(width: 8.w),
                                          Expanded(
                                            child: Text(
                                              entry.value.join(', '),
                                              style: TextStyle(
                                                color: context
                                                    .appThemeColors
                                                    .textPrimary,
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                          ],
                          SizedBox(height: 32.h),
                          if (onBack != null)
                            SizedBox(
                              width: double.infinity,
                              child: PrimaryButton(
                                title: LocalizationProvider.localizationsOf(
                                  context,
                                ).back,
                                onPressed: onBack,
                                height: 52.h,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                if (state is! RegisterError) SizedBox(height: 40.h),
              ],
            ),
          );
        },
      ),
    );
  }
}
