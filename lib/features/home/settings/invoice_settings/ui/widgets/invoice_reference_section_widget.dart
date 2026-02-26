import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../models/invoice_reference_option.dart';
import 'reference_option_card_widget.dart';

class InvoiceReferenceSectionWidget extends StatelessWidget {
  const InvoiceReferenceSectionWidget({
    super.key,
    required this.selectedOption,
    required this.onOptionChanged,
  });

  final InvoiceReferenceOption selectedOption;
  final Function(InvoiceReferenceOption) onOptionChanged;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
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
                Icons.description_outlined,
                color: context.appThemeColors.textPrimary,
                size: 24.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                loc.invoiceReference,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          ReferenceOptionCardWidget(
            title: loc.canBeChanged,
            description: loc.invoiceReferenceCanBeChangedDescription,
            isSelected: selectedOption == InvoiceReferenceOption.canBeChanged,
            onTap: () => onOptionChanged(InvoiceReferenceOption.canBeChanged),
          ),
          SizedBox(height: 12.h),
          ReferenceOptionCardWidget(
            title: loc.cantBeChanged,
            description: loc.invoiceReferenceFixedDescription,
            isSelected: selectedOption == InvoiceReferenceOption.cannotBeChanged,
            onTap: () => onOptionChanged(InvoiceReferenceOption.cannotBeChanged),
          ),
        ],
      ),
    );
  }
}

