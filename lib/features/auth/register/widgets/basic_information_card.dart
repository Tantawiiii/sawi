import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/app_text_field.dart';
import '../cubit/register_cubit.dart';
import '../models/city_model.dart';
import '../models/company_type_model.dart';
import 'city_dropdown.dart';
import 'company_type_dropdown.dart';
import 'logo_upload_section.dart';

class BasicInformationCard extends StatelessWidget {
  const BasicInformationCard({
    super.key,
    required this.companyNameArabicController,
    required this.companyNameEnglishController,
    required this.telephoneController,
    required this.emailController,
    required this.passwordController,
    required this.passwordConfirmationController,
    required this.companyNationalAddressController,
    required this.selectedCompanyTypeId,
    required this.selectedCityId,
    required this.selectedLogo,
    required this.onCompanyTypeChanged,
    required this.onCityChanged,
    required this.onPickLogo,
    required this.onRemoveLogo,
  });

  final TextEditingController companyNameArabicController;
  final TextEditingController companyNameEnglishController;
  final TextEditingController telephoneController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController passwordConfirmationController;
  final TextEditingController companyNationalAddressController;
  final int? selectedCompanyTypeId;
  final int? selectedCityId;
  final dynamic selectedLogo;
  final Function(int?) onCompanyTypeChanged;
  final Function(int?) onCityChanged;
  final VoidCallback onPickLogo;
  final VoidCallback onRemoveLogo;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.appThemeColors.border.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Icons.grid_view_outlined,
                  color: AppColors.primary,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                localizations.basicInformation,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),

          Text(
            localizations.companyLegalNameArabic,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: companyNameArabicController,
            hint: localizations.companyLegalNameArabicHint,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterCompanyNameArabic;
              }

              final arabicRegex = RegExp(r'[\u0600-\u06FF\s]+');
              if (!arabicRegex.hasMatch(value)) {
                return 'يجب إدخال النص باللغة العربية';
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          Text(
            localizations.companyLegalNameEnglish,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: companyNameEnglishController,
            hint: localizations.companyLegalNameEnglishHint,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterCompanyNameEnglish;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          Text(
            localizations.telephoneNumber,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: telephoneController,
            hint: localizations.telephoneNumberHint,
            keyboardType: TextInputType.phone,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterTelephoneNumber;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          // Email
          Text(
            localizations.emailAddress,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: emailController,
            hint: localizations.emailAddressHint,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterEmail;
              }
              if (!value.contains('@') || !value.contains('.')) {
                return localizations.pleaseEnterValidEmail;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          // Password
          Text(
            localizations.password,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: passwordController,
            hint: localizations.passwordHint,
            obscure: true,
            obscurable: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterPassword;
              }
              if (value.length < 8) {
                return localizations.passwordMinLength;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          // Confirm Password
          Text(
            localizations.confirmPassword,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: passwordConfirmationController,
            hint: localizations.confirmPasswordHint,
            obscure: true,
            obscurable: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterConfirmPassword;
              }
              if (value != passwordController.text) {
                return localizations.passwordsDoNotMatch;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          // Company Type
          Text(
            localizations.companyType,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          BlocBuilder<RegisterCubit, RegisterState>(
            builder: (context, state) {
              final cubit = context.read<RegisterCubit>();
              List<CompanyTypeModel>? companyTypes = cubit.loadedCompanyTypes;
              bool isLoading = false;

              if (state is CompanyTypesLoading) {
                isLoading = true;
              } else if (state is CompanyTypesLoaded) {
                companyTypes = state.companyTypes;
              } else if (state is CompanyTypesError) {
                // Show error state if needed
              }

              return CompanyTypeDropdown(
                selectedCompanyTypeId: selectedCompanyTypeId,
                onChanged: onCompanyTypeChanged,
                companyTypes: companyTypes,
                isLoading: isLoading,
                validator: (value) {
                  if (value == null) {
                    return localizations.pleaseSelectCompanyType;
                  }
                  return null;
                },
              );
            },
          ),
          SizedBox(height: 16.h),

          Text(
            localizations.city,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          BlocBuilder<RegisterCubit, RegisterState>(
            builder: (context, state) {
              final cubit = context.read<RegisterCubit>();
              List<CityModel>? cities = cubit.loadedCities;
              bool isLoading = false;

              if (state is CitiesLoading) {
                isLoading = true;
              } else if (state is CitiesLoaded) {
                cities = state.cities;
              } else if (state is CitiesError) {
              }

              return CityDropdown(
                selectedCityId: selectedCityId,
                onChanged: onCityChanged,
                cities: cities,
                isLoading: isLoading,
                validator: (value) {
                  if (value == null) {
                    return localizations.pleaseSelectCity;
                  }
                  return null;
                },
              );
            },
          ),
          SizedBox(height: 16.h),

          Text(
            localizations.companyNationalAddressId,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: companyNationalAddressController,
            hint: localizations.companyNationalAddressIdHint,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterCompanyNationalAddressId;
              }
              if (value.length > 10) {
                return 'يجب ألا يتجاوز العنوان الوطني10  أرقام';
              }
              return null;
            },
          ),
          SizedBox(height: 24.h),
          Text(
            localizations.companyLogo,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            localizations.uploadLogoOptional,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 12.h),
          LogoUploadSection(
            selectedLogo: selectedLogo,
            onPickLogo: onPickLogo,
            onRemoveLogo: onRemoveLogo,
          ),
        ],
      ),
    );
  }
}
