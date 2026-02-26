import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../../models/invoice_model.dart';
import 'invoice_card_widget.dart';

class InvoiceCardsListWidget extends StatelessWidget {
  final List<InvoiceModel> invoices;
  final Function(InvoiceModel)? onInvoiceTap;

  const InvoiceCardsListWidget({
    super.key,
    required this.invoices,
    this.onInvoiceTap,
  });

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    if (invoices.isEmpty) {
      return Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: context.appThemeColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: context.appThemeColors.border.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            loc.noInvoicesFound,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 16.sp,
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: invoices.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: index == invoices.length - 1 ? 0 : 12.h,
          ),
          child: InvoiceCardWidget(
            invoice: invoices[index],
            onTap: onInvoiceTap != null
                ? () => onInvoiceTap!(invoices[index])
                : null,
          ),
        );
      },
    );
  }
}

