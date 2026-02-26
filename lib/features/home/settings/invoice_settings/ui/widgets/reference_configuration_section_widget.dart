import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';

class ReferenceConfigurationSectionWidget extends StatefulWidget {
  const ReferenceConfigurationSectionWidget({
    super.key,
    required this.referenceIdentifierController,
    required this.selectedSerialNumber,
    required this.serialNumbers,
    required this.onSerialNumberChanged,
    required this.onReferenceIdentifierChanged,
  });

  final TextEditingController referenceIdentifierController;
  final String selectedSerialNumber;
  final List<String> serialNumbers;
  final Function(String) onSerialNumberChanged;
  final VoidCallback onReferenceIdentifierChanged;

  @override
  State<ReferenceConfigurationSectionWidget> createState() =>
      _ReferenceConfigurationSectionWidgetState();
}

class _ReferenceConfigurationSectionWidgetState
    extends State<ReferenceConfigurationSectionWidget> {
  String get _nextInvoiceNumber =>
      '${widget.referenceIdentifierController.text}-${widget.selectedSerialNumber}';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.appThemeColors.border.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.format_list_numbered,
                color: context.appThemeColors.textPrimary,
                size: 24.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                'Reference Configuration',
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          _buildReferenceIdentifierField(),
          SizedBox(height: 20.h),
          _buildSerialNumberDropdown(),
          SizedBox(height: 20.h),
          _buildPreviewButton(),
        ],
      ),
    );
  }

  Widget _buildReferenceIdentifierField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Reference Identifier',
          style: TextStyle(
            color: context.appThemeColors.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: widget.referenceIdentifierController,
          onChanged: (_) => widget.onReferenceIdentifierChanged(),
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: context.appThemeColors.surfaceVariant,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: context.appThemeColors.border, width: 1.5),
              borderRadius: BorderRadius.circular(14.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          'Used at the start of every invoice number.',
          style: TextStyle(
            color: context.appThemeColors.textTertiary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildSerialNumberDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Serial Number Start',
          style: TextStyle(
            color: context.appThemeColors.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            color: context.appThemeColors.surfaceVariant,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: context.appThemeColors.border, width: 1.5),
          ),
          child: DropdownButtonFormField<String>(
            value: widget.selectedSerialNumber,
            decoration: InputDecoration(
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
              Icons.arrow_drop_down,
              color: context.appThemeColors.textSecondary,
              size: 24.sp,
            ),
            items: widget.serialNumbers.map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (String? newValue) {
              if (newValue != null) {
                widget.onSerialNumberChanged(newValue);
              }
            },
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          'Set the starting number for your invoice sequence.',
          style: TextStyle(
            color: context.appThemeColors.textTertiary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewButton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Preview: Next Invoice Number',
          style: TextStyle(
            color: context.appThemeColors.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          decoration: BoxDecoration(
            color: context.appThemeColors.surfaceVariant,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: context.appThemeColors.border, width: 1.5),
          ),
          child: Center(
            child: Text(
              _nextInvoiceNumber,
              style: TextStyle(
                color: context.appThemeColors.textPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
