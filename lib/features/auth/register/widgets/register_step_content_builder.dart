import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../cubit/register_cubit.dart';
import 'authorization_information_card.dart';
import 'banking_details_card.dart';
import 'basic_information_card.dart';
import 'business_details_card.dart';
import 'legal_information_card.dart';
import 'review_card.dart';
import 'submission_screen.dart';

class RegisterStepContentBuilder {
  static Widget buildStepContent({
    required int currentStep,
    required TextEditingController companyNameArabicController,
    required TextEditingController companyNameEnglishController,
    required TextEditingController telephoneController,
    required TextEditingController emailController,
    required TextEditingController passwordController,
    required TextEditingController passwordConfirmationController,
    required TextEditingController companyNationalAddressController,
    required TextEditingController yearsInOperationController,
    required TextEditingController companyAddressController,
    required TextEditingController commercialRegistrationNumberController,
    required TextEditingController taxIdNumberController,
    required TextEditingController authorizedPersonFullNameController,
    required TextEditingController authorizedPersonNationalIdController,
    required TextEditingController ibanNumberController,
    required int? selectedCompanyTypeId,
    required int? selectedCityId,
    required int? selectedBusinessActivityId,
    required int? selectedCompanySizeId,
    required int? selectedRevenueRangeId,
    required int? selectedBankId,
    required File? selectedLogo,
    required File? commercialRegistrationCertificate,
    required File? zatcaCertificate,
    required File? addressProof,
    required File? authorizationLetter,
    required File? ibanCertificate,
    required ValueChanged<int?> onCompanyTypeChanged,
    required ValueChanged<int?> onCityChanged,
    required ValueChanged<int?> onBusinessActivityChanged,
    required ValueChanged<int?> onCompanySizeChanged,
    required ValueChanged<int?> onRevenueChanged,
    required ValueChanged<int?> onBankChanged,
    required VoidCallback onPickLogo,
    required VoidCallback onRemoveLogo,
    required ValueChanged<File?> onCommercialRegistrationCertificateChanged,
    required ValueChanged<File?> onZatcaCertificateChanged,
    required ValueChanged<File?> onAddressProofChanged,
    required ValueChanged<File?> onAuthorizationLetterChanged,
    required ValueChanged<File?> onIbanCertificateChanged,
    VoidCallback? onBack,
  }) {
    switch (currentStep) {
      case 0:
        return _buildBasicInformationStep(
          companyNameArabicController: companyNameArabicController,
          companyNameEnglishController: companyNameEnglishController,
          telephoneController: telephoneController,
          emailController: emailController,
          passwordController: passwordController,
          passwordConfirmationController: passwordConfirmationController,
          companyNationalAddressController: companyNationalAddressController,
          selectedCompanyTypeId: selectedCompanyTypeId,
          selectedCityId: selectedCityId,
          selectedLogo: selectedLogo,
          onCompanyTypeChanged: onCompanyTypeChanged,
          onCityChanged: onCityChanged,
          onPickLogo: onPickLogo,
          onRemoveLogo: onRemoveLogo,
          selectedBusinessActivityId: selectedBusinessActivityId,
          yearsInOperationController: yearsInOperationController,
          companyAddressController: companyAddressController,
          selectedCompanySizeId: selectedCompanySizeId,
          selectedRevenueRangeId: selectedRevenueRangeId,
          onBusinessActivityChanged: onBusinessActivityChanged,
          onCompanySizeChanged: onCompanySizeChanged,
          onRevenueChanged: onRevenueChanged,
        );
      case 1:
        return _buildLegalInformationStep(
          commercialRegistrationNumberController:
              commercialRegistrationNumberController,
          taxIdNumberController: taxIdNumberController,
          commercialRegistrationCertificate: commercialRegistrationCertificate,
          zatcaCertificate: zatcaCertificate,
          addressProof: addressProof,
          onCommercialRegistrationCertificateChanged:
              onCommercialRegistrationCertificateChanged,
          onZatcaCertificateChanged: onZatcaCertificateChanged,
          onAddressProofChanged: onAddressProofChanged,
        );
      case 2:
        return _buildAuthorizationInformationStep(
          authorizedPersonFullNameController:
              authorizedPersonFullNameController,
          authorizedPersonNationalIdController:
              authorizedPersonNationalIdController,
          authorizationLetter: authorizationLetter,
          onAuthorizationLetterChanged: onAuthorizationLetterChanged,
        );
      case 3:
        return _buildBankingDetailsStep(
          selectedBankId: selectedBankId,
          ibanNumberController: ibanNumberController,
          ibanCertificate: ibanCertificate,
          onBankChanged: onBankChanged,
          onIbanCertificateChanged: onIbanCertificateChanged,
        );
      case 4:
        return _buildReviewStep(
          companyNameArabicController: companyNameArabicController,
          companyNameEnglishController: companyNameEnglishController,
          telephoneController: telephoneController,
          yearsInOperationController: yearsInOperationController,
          companyAddressController: companyAddressController,
          commercialRegistrationNumberController:
              commercialRegistrationNumberController,
          taxIdNumberController: taxIdNumberController,
          authorizedPersonFullNameController:
              authorizedPersonFullNameController,
          authorizedPersonNationalIdController:
              authorizedPersonNationalIdController,
          ibanNumberController: ibanNumberController,
          selectedCompanyTypeId: selectedCompanyTypeId,
          selectedBusinessActivityId: selectedBusinessActivityId,
          selectedCompanySizeId: selectedCompanySizeId,
          selectedRevenueRangeId: selectedRevenueRangeId,
          selectedBankId: selectedBankId,
          selectedLogo: selectedLogo,
          commercialRegistrationCertificate: commercialRegistrationCertificate,
          zatcaCertificate: zatcaCertificate,
          addressProof: addressProof,
          authorizationLetter: authorizationLetter,
          ibanCertificate: ibanCertificate,
        );
      case 5:
        return SubmissionScreen(onBack: onBack);
      default:
        return const SizedBox.shrink();
    }
  }

  static Widget _buildBasicInformationStep({
    required TextEditingController companyNameArabicController,
    required TextEditingController companyNameEnglishController,
    required TextEditingController telephoneController,
    required TextEditingController emailController,
    required TextEditingController passwordController,
    required TextEditingController passwordConfirmationController,
    required TextEditingController companyNationalAddressController,
    required int? selectedCompanyTypeId,
    required int? selectedCityId,
    required File? selectedLogo,
    required ValueChanged<int?> onCompanyTypeChanged,
    required ValueChanged<int?> onCityChanged,
    required VoidCallback onPickLogo,
    required VoidCallback onRemoveLogo,
    required int? selectedBusinessActivityId,
    required TextEditingController yearsInOperationController,
    required TextEditingController companyAddressController,
    required int? selectedCompanySizeId,
    required int? selectedRevenueRangeId,
    required ValueChanged<int?> onBusinessActivityChanged,
    required ValueChanged<int?> onCompanySizeChanged,
    required ValueChanged<int?> onRevenueChanged,
  }) {
    return Column(
      children: [
        BasicInformationCard(
          companyNameArabicController: companyNameArabicController,
          companyNameEnglishController: companyNameEnglishController,
          telephoneController: telephoneController,
          emailController: emailController,
          passwordController: passwordController,
          passwordConfirmationController: passwordConfirmationController,
          companyNationalAddressController: companyNationalAddressController,
          selectedCompanyTypeId: selectedCompanyTypeId,
          selectedCityId: selectedCityId,
          selectedLogo: selectedLogo,
          onCompanyTypeChanged: onCompanyTypeChanged,
          onCityChanged: onCityChanged,
          onPickLogo: onPickLogo,
          onRemoveLogo: onRemoveLogo,
        ),
        SizedBox(height: 24.h),
        BusinessDetailsCard(
          selectedBusinessActivityId: selectedBusinessActivityId,
          yearsInOperationController: yearsInOperationController,
          companyAddressController: companyAddressController,
          selectedCompanySizeId: selectedCompanySizeId,
          selectedRevenueRangeId: selectedRevenueRangeId,
          onBusinessActivityChanged: onBusinessActivityChanged,
          onCompanySizeChanged: onCompanySizeChanged,
          onRevenueChanged: onRevenueChanged,
        ),
      ],
    );
  }

  static Widget _buildLegalInformationStep({
    required TextEditingController commercialRegistrationNumberController,
    required TextEditingController taxIdNumberController,
    required File? commercialRegistrationCertificate,
    required File? zatcaCertificate,
    required File? addressProof,
    required ValueChanged<File?> onCommercialRegistrationCertificateChanged,
    required ValueChanged<File?> onZatcaCertificateChanged,
    required ValueChanged<File?> onAddressProofChanged,
  }) {
    return LegalInformationCard(
      commercialRegistrationNumberController:
          commercialRegistrationNumberController,
      taxIdNumberController: taxIdNumberController,
      commercialRegistrationCertificate: commercialRegistrationCertificate,
      zatcaCertificate: zatcaCertificate,
      addressProof: addressProof,
      onCommercialRegistrationCertificateChanged:
          onCommercialRegistrationCertificateChanged,
      onZatcaCertificateChanged: onZatcaCertificateChanged,
      onAddressProofChanged: onAddressProofChanged,
    );
  }

  static Widget _buildAuthorizationInformationStep({
    required TextEditingController authorizedPersonFullNameController,
    required TextEditingController authorizedPersonNationalIdController,
    required File? authorizationLetter,
    required ValueChanged<File?> onAuthorizationLetterChanged,
  }) {
    return AuthorizationInformationCard(
      authorizedPersonFullNameController: authorizedPersonFullNameController,
      authorizedPersonNationalIdController:
          authorizedPersonNationalIdController,
      authorizationLetter: authorizationLetter,
      onAuthorizationLetterChanged: onAuthorizationLetterChanged,
    );
  }

  static Widget _buildBankingDetailsStep({
    required int? selectedBankId,
    required TextEditingController ibanNumberController,
    required File? ibanCertificate,
    required ValueChanged<int?> onBankChanged,
    required ValueChanged<File?> onIbanCertificateChanged,
  }) {
    return BankingDetailsCard(
      selectedBankId: selectedBankId,
      ibanNumberController: ibanNumberController,
      ibanCertificate: ibanCertificate,
      onBankChanged: onBankChanged,
      onIbanCertificateChanged: onIbanCertificateChanged,
    );
  }

  static Widget _buildReviewStep({
    required TextEditingController companyNameArabicController,
    required TextEditingController companyNameEnglishController,
    required TextEditingController telephoneController,
    required TextEditingController yearsInOperationController,
    required TextEditingController companyAddressController,
    required TextEditingController commercialRegistrationNumberController,
    required TextEditingController taxIdNumberController,
    required TextEditingController authorizedPersonFullNameController,
    required TextEditingController authorizedPersonNationalIdController,
    required TextEditingController ibanNumberController,
    required int? selectedCompanyTypeId,
    required int? selectedBusinessActivityId,
    required int? selectedCompanySizeId,
    required int? selectedRevenueRangeId,
    required int? selectedBankId,
    required File? selectedLogo,
    required File? commercialRegistrationCertificate,
    required File? zatcaCertificate,
    required File? addressProof,
    required File? authorizationLetter,
    required File? ibanCertificate,
  }) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        final cubit = context.read<RegisterCubit>();
        String? companyTypeName;
        String? businessActivityName;
        String? companySizeName;
        String? revenueRangeName;
        String? bankName;

        // Get names from loaded data
        if (cubit.loadedCompanyTypes != null && selectedCompanyTypeId != null) {
          final companyType = cubit.loadedCompanyTypes!.firstWhere(
            (type) => type.id == selectedCompanyTypeId,
            orElse: () => cubit.loadedCompanyTypes!.first,
          );
          companyTypeName = companyType.nameEn;
        }

        if (cubit.loadedBusinessActivities != null &&
            selectedBusinessActivityId != null) {
          final businessActivity = cubit.loadedBusinessActivities!.firstWhere(
            (activity) => activity.id == selectedBusinessActivityId,
            orElse: () => cubit.loadedBusinessActivities!.first,
          );
          businessActivityName = businessActivity.name;
        }

        if (cubit.loadedCompanySizes != null && selectedCompanySizeId != null) {
          final companySize = cubit.loadedCompanySizes!.firstWhere(
            (size) => size.id == selectedCompanySizeId,
            orElse: () => cubit.loadedCompanySizes!.first,
          );
          companySizeName = companySize.sizeNumber;
        }

        if (cubit.loadedRevenueRanges != null &&
            selectedRevenueRangeId != null) {
          final revenueRange = cubit.loadedRevenueRanges!.firstWhere(
            (range) => range.id == selectedRevenueRangeId,
            orElse: () => cubit.loadedRevenueRanges!.first,
          );
          revenueRangeName = revenueRange.number;
        }

        if (cubit.loadedBanks != null && selectedBankId != null) {
          final bank = cubit.loadedBanks!.firstWhere(
            (b) => b.id == selectedBankId,
            orElse: () => cubit.loadedBanks!.first,
          );
          bankName = bank.name;
        }

        return ReviewCard(
          companyNameArabic: companyNameArabicController.text,
          companyNameEnglish: companyNameEnglishController.text,
          telephone: telephoneController.text,
          companyType: companyTypeName,
          businessActivity: businessActivityName ?? '',
          yearsInOperation: yearsInOperationController.text,
          companyAddress: companyAddressController.text,
          companySize: companySizeName,
          revenue: revenueRangeName,
          commercialRegistrationNumber:
              commercialRegistrationNumberController.text,
          taxIdNumber: taxIdNumberController.text,
          authorizedPersonFullName: authorizedPersonFullNameController.text,
          authorizedPersonNationalId: authorizedPersonNationalIdController.text,
          bankName: bankName,
          ibanNumber: ibanNumberController.text,
          hasLogo: selectedLogo != null,
          hasCommercialRegistrationCertificate:
              commercialRegistrationCertificate != null,
          hasZatcaCertificate: zatcaCertificate != null,
          hasAddressProof: addressProof != null,
          hasAuthorizationLetter: authorizationLetter != null,
          hasIbanCertificate: ibanCertificate != null,
        );
      },
    );
  }
}
