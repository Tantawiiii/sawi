import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../../../../../features/home/invoices/models/invoices_list_response_model.dart';

class PaginationWidget extends StatelessWidget {
  final int currentPageSize;
  final Function(int) onPageSizeChanged;
  final PaginationModel? pagination;
  final Function(int)? onPageChanged;
  final List<int> pageSizeOptions;

  const PaginationWidget({
    super.key,
    required this.currentPageSize,
    required this.onPageSizeChanged,
    this.pagination,
    this.onPageChanged,
    this.pageSizeOptions = const [5, 10, 20, 40],
  });

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Column(
      children: [
        // Page size selector
        Container(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  loc.totalViewInPage,
                  style: TextStyle(
                    color: context.appThemeColors.textSecondary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              ...pageSizeOptions.map((size) => Padding(
                    padding: EdgeInsets.only(right: 6.w),
                    child: GestureDetector(
                      onTap: () => onPageSizeChanged(size),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                        decoration: BoxDecoration(
                          color: currentPageSize == size
                              ? AppColors.secondary
                              : context.appThemeColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            color: currentPageSize == size
                                ? AppColors.secondary
                                : context.appThemeColors.border,
                          ),
                        ),
                        child: Text(
                          size.toString(),
                          style: TextStyle(
                            color: currentPageSize == size
                                ? context.appThemeColors.textPrimary
                                : context.appThemeColors.textSecondary,
                            fontSize: 14.sp,
                            fontWeight: currentPageSize == size
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  )),
            ],
          ),
        ),
        // Page navigation
        if (pagination != null && pagination!.lastPage > 1 && onPageChanged != null)
          Container(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Previous button
                IconButton(
                  onPressed: pagination!.currentPage > 1
                      ? () => onPageChanged!(pagination!.currentPage - 1)
                      : null,
                  icon: Icon(
                    Icons.chevron_left,
                    color: pagination!.currentPage > 1
                        ? context.appThemeColors.textPrimary
                        : context.appThemeColors.textTertiary,
                  ),
                ),
                SizedBox(width: 8.w),
                // Page numbers
                ...List.generate(
                  pagination!.lastPage > 5 ? 5 : pagination!.lastPage,
                  (index) {
                    int pageNumber;
                    if (pagination!.lastPage <= 5) {
                      pageNumber = index + 1;
                    } else if (pagination!.currentPage <= 3) {
                      pageNumber = index + 1;
                    } else if (pagination!.currentPage >= pagination!.lastPage - 2) {
                      pageNumber = pagination!.lastPage - 4 + index;
                    } else {
                      pageNumber = pagination!.currentPage - 2 + index;
                    }
                    final isCurrentPage = pageNumber == pagination!.currentPage;
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: GestureDetector(
                        onTap: () => onPageChanged!(pageNumber),
                        child: Container(
                          width: 32.w,
                          height: 32.h,
                          decoration: BoxDecoration(
                            color: isCurrentPage
                                ? AppColors.secondary
                                : context.appThemeColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: isCurrentPage
                                  ? AppColors.secondary
                                  : context.appThemeColors.border,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              pageNumber.toString(),
                              style: TextStyle(
                                color: isCurrentPage
                                    ? context.appThemeColors.textPrimary
                                    : context.appThemeColors.textSecondary,
                                fontSize: 14.sp,
                                fontWeight: isCurrentPage
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(width: 8.w),
                // Next button
                IconButton(
                  onPressed: pagination!.currentPage < pagination!.lastPage
                      ? () => onPageChanged!(pagination!.currentPage + 1)
                      : null,
                  icon: Icon(
                    Icons.chevron_right,
                    color: pagination!.currentPage < pagination!.lastPage
                        ? context.appThemeColors.textPrimary
                        : context.appThemeColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
        // Page info
        if (pagination != null)
          Padding(
            padding: EdgeInsets.only(top: 8.h),
            child: Text(
              '${loc.showing} ${pagination!.from}-${pagination!.to} ${loc.of} ${pagination!.total}',
              style: TextStyle(
                color: context.appThemeColors.textTertiary,
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
      ],
    );
  }
}

