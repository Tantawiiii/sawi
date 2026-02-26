import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/app_text_field.dart';
import '../cubit/register_cubit.dart';
import '../models/business_activity_model.dart';
import '../models/company_size_model.dart';
import '../models/revenue_range_model.dart';
import 'business_activity_dropdown.dart';
import 'company_size_dropdown.dart';
import 'revenue_dropdown.dart';

class BusinessDetailsCard extends StatelessWidget {
  const BusinessDetailsCard({
    super.key,
    required this.selectedBusinessActivityId,
    required this.yearsInOperationController,
    required this.companyAddressController,
    required this.selectedCompanySizeId,
    required this.selectedRevenueRangeId,
    required this.onBusinessActivityChanged,
    required this.onCompanySizeChanged,
    required this.onRevenueChanged,
  });

  final int? selectedBusinessActivityId;
  final TextEditingController yearsInOperationController;
  final TextEditingController companyAddressController;
  final int? selectedCompanySizeId;
  final int? selectedRevenueRangeId;
  final Function(int?) onBusinessActivityChanged;
  final Function(int?) onCompanySizeChanged;
  final Function(int?) onRevenueChanged;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.appThemeColors.border.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card Header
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
                localizations.businessDetails,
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
          // Business Activity
          Text(
            localizations.businessActivity,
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
              List<BusinessActivityModel>? businessActivities = cubit.loadedBusinessActivities;
              bool isLoading = false;

              if (state is BusinessActivitiesLoading) {
                isLoading = true;
              } else if (state is BusinessActivitiesLoaded) {
                businessActivities = state.businessActivities;
              } else if (state is BusinessActivitiesError) {
                // Show error state if needed
              }

              return BusinessActivityDropdown(
                selectedBusinessActivityId: selectedBusinessActivityId,
                onChanged: onBusinessActivityChanged,
                businessActivities: businessActivities,
                isLoading: isLoading,
                validator: (value) {
                  if (value == null) {
                    return localizations.pleaseEnterBusinessActivity;
                  }
                  return null;
                },
              );
            },
          ),
          SizedBox(height: 16.h),
          // Years in Operation
          Text(
            localizations.yearsInOperation,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: yearsInOperationController,
            hint: localizations.yearsInOperationHint,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterYearsInOperation;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          // Company National Address
          Text(
            localizations.companyNationalAddress,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: companyAddressController,
            hint: localizations.companyNationalAddressHint,
            maxLines: 4,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterCompanyAddress;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          // Company Size
          Text(
            localizations.companySize,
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
              List<CompanySizeModel>? companySizes = cubit.loadedCompanySizes;
              bool isLoading = false;

              if (state is CompanySizesLoading) {
                isLoading = true;
              } else if (state is CompanySizesLoaded) {
                companySizes = state.companySizes;
              } else if (state is CompanySizesError) {
                // Show error state if needed
              }

              return CompanySizeDropdown(
                selectedCompanySizeId: selectedCompanySizeId,
                onChanged: onCompanySizeChanged,
                companySizes: companySizes,
                isLoading: isLoading,
                validator: (value) {
                  if (value == null) {
                    return localizations.pleaseSelectCompanySize;
                  }
                  return null;
                },
              );
            },
          ),
          SizedBox(height: 16.h),
          // Revenue (SAR)
          Text(
            localizations.revenueSar,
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
              List<RevenueRangeModel>? revenueRanges = cubit.loadedRevenueRanges;
              bool isLoading = false;

              if (state is RevenueRangesLoading) {
                isLoading = true;
              } else if (state is RevenueRangesLoaded) {
                revenueRanges = state.revenueRanges;
              } else if (state is RevenueRangesError) {
                // Show error state if needed
              }

              return RevenueDropdown(
                selectedRevenueRangeId: selectedRevenueRangeId,
                onChanged: onRevenueChanged,
                revenueRanges: revenueRanges,
                isLoading: isLoading,
                validator: (value) {
                  if (value == null) {
                    return localizations.pleaseSelectRevenueRange;
                  }
                  return null;
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
