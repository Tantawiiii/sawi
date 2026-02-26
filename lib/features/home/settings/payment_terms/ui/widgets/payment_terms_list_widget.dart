import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../../core/localization/app_localizations.dart';
import '../../../../../../core/localization/localization_provider.dart';
import '../../models/payment_term_model.dart';

class PaymentTermsListWidget extends StatelessWidget {
  const PaymentTermsListWidget({
    super.key,
    required this.paymentTerms,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleActive,
  });

  final List<PaymentTerm> paymentTerms;
  final Function(PaymentTerm) onEdit;
  final Function(int) onDelete;
  final Function(PaymentTerm) onToggleActive;

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    if (paymentTerms.isEmpty) {
      return Container(
        padding: EdgeInsets.all(40.w),
        decoration: BoxDecoration(
          color: context.appThemeColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
              color: context.appThemeColors.border.withValues(alpha: 0.3),
              width: 1),
        ),
        child: Center(
          child: Text(
            loc.noPaymentTermsFound,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
              fontSize: 14.sp,
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: paymentTerms.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (context, index) {
        return _buildCard(context, loc, paymentTerms[index]);
      },
    );
  }

  Widget _buildCard(
      BuildContext context, AppLocalizations loc, PaymentTerm term) {
    final c = context.appThemeColors;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onEdit(term),
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
                color: c.border.withValues(alpha: 0.3), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      term.paymentCondition,
                      style: TextStyle(
                        color: c.textPrimary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: term.isActive
                          ? AppColors.success.withValues(alpha: 0.2)
                          : AppColors.error.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      term.isActive ? loc.active : loc.inactive,
                      style: TextStyle(
                        color: term.isActive ? AppColors.success : AppColors.error,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Text(
                    '${loc.numberOfDaysDue}: ',
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${term.numberOfDaysDue}',
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              if (term.description != null && term.description!.isNotEmpty) ...[
                SizedBox(height: 8.h),
                Text(
                  term.description!,
                  style: TextStyle(
                    color: c.textSecondary,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: Icon(
                      term.isActive ? Icons.toggle_on : Icons.toggle_off,
                      color: term.isActive ? AppColors.success : c.textTertiary,
                      size: 28.sp,
                    ),
                    onPressed: () => onToggleActive(term),
                    tooltip: term.isActive ? loc.deactivate : loc.activate,
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.edit_outlined,
                      color: AppColors.secondary,
                      size: 22.sp,
                    ),
                    onPressed: () => onEdit(term),
                    tooltip: loc.edit,
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.delete_outline,
                      color: AppColors.error,
                      size: 22.sp,
                    ),
                    onPressed: () => onDelete(term.paymentTermsId),
                    tooltip: loc.delete,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
