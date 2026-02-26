import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/app_text_field.dart';
import '../cubit/register_cubit.dart';
import '../models/bank_model.dart';
import 'bank_dropdown.dart';
import 'pdf_upload_section.dart';

class BankingDetailsCard extends StatelessWidget {
  const BankingDetailsCard({
    super.key,
    required this.selectedBankId,
    required this.ibanNumberController,
    required this.ibanCertificate,
    required this.onBankChanged,
    required this.onIbanCertificateChanged,
  });

  final int? selectedBankId;
  final TextEditingController ibanNumberController;
  final File? ibanCertificate;
  final Function(int?) onBankChanged;
  final Function(File?) onIbanCertificateChanged;

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.appThemeColors.border.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          _buildSectionHeader(
            context,
            icon: Icons.grid_view_outlined,
            title: localizations.bankingDetails,
          ),
          SizedBox(height: 24.h),
          Text(
            localizations.bankName,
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
              List<BankModel>? banks = cubit.loadedBanks;
              bool isLoading = false;

              if (state is BanksLoading) {
                isLoading = true;
              } else if (state is BanksLoaded) {
                banks = state.banks;
              } else if (state is BanksError) {
                // Show error state if needed
              }

              return BankDropdown(
                selectedBankId: selectedBankId,
                onChanged: onBankChanged,
                banks: banks,
                isLoading: isLoading,
                validator: (value) {
                  if (value == null) {
                    return localizations.pleaseSelectBank;
                  }
                  return null;
                },
              );
            },
          ),
          SizedBox(height: 16.h),

          // Bank IBAN Number
          Text(
            localizations.bankIbanNumber,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 8.h),
          AppTextField(
            controller: ibanNumberController,
            hint: localizations.bankIbanNumberHint,
            keyboardType: TextInputType.text,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[A-Z0-9\s]')),
              LengthLimitingTextInputFormatter(29), // 24 chars + 5 spaces
              _IbanInputFormatter(),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return localizations.pleaseEnterIbanNumber;
              }
              // Remove spaces for validation
              final ibanWithoutSpaces = value.replaceAll(' ', '');
              if (ibanWithoutSpaces.length != 24) {
                return localizations.pleaseEnterValidIbanNumber;
              }
              return null;
            },
          ),
          SizedBox(height: 24.h),

          // Upload Bank IBAN Certificate
          Text(
            localizations.uploadBankIbanCertificate,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            localizations.uploadOfficialIban,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            localizations.certificateFromYourBank,
            style: TextStyle(
              color: context.appThemeColors.textTertiary,
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 8.h),
          PdfUploadSection(
            selectedFile: ibanCertificate,
            onPickFile: onIbanCertificateChanged,
            onRemoveFile: () {
              onIbanCertificateChanged(null);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, {required IconData icon, required String title}) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20.sp),
        ),
        SizedBox(width: 12.w),
        Text(
          title,
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}

// Custom input formatter for IBAN formatting (00 0000 0000 0000 0000 0000)
class _IbanInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll(' ', '').toUpperCase();
    if (text.length > 24) {
      return oldValue;
    }

    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (i > 0 && i % 4 == 0) {
        buffer.write(' ');
      }
      buffer.write(text[i]);
    }

    final formatted = buffer.toString();
    // Calculate new cursor position accounting for spaces
    final oldTextWithoutSpaces = oldValue.text.replaceAll(' ', '');
    final cursorOffset =
        newValue.selection.baseOffset -
        oldValue.text.length +
        oldTextWithoutSpaces.length;
    final newCursorPosition = (cursorOffset + (cursorOffset ~/ 4)).clamp(
      0,
      formatted.length,
    );

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: newCursorPosition),
    );
  }
}
