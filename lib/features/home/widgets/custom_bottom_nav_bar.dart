import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../core/localization/localization_provider.dart';

enum NavItem { dashboard, invoices, payments, clients, products }

class CustomBottomNavBar extends StatelessWidget {
  final NavItem selectedItem;
  final Function(NavItem) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.selectedItem,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Container(
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 90.h,
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildNavItem(
                context,
                NavItem.dashboard,
                Icons.dashboard_outlined,
                Icons.dashboard,
                loc.dashboard,
              ),
              _buildNavItem(
                context,
                NavItem.invoices,
                Icons.description_outlined,
                Icons.description,
                loc.invoices,
              ),
              _buildNavItem(
                context,
                NavItem.payments,
                Icons.credit_card_outlined,
                Icons.credit_card,
                loc.payments,
              ),
              _buildNavItem(
                context,
                NavItem.clients,
                Icons.people_outline,
                Icons.people,
                loc.clients,
              ),
              _buildNavItem(
                context,
                NavItem.products,
                Icons.business_outlined,
                Icons.business,
                loc.products,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    NavItem item,
    IconData outlinedIcon,
    IconData filledIcon,
    String label,
  ) {
    final isSelected = selectedItem == item;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(item),
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 1.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  if (isSelected) ...[
                    Container(
                      width: 45.w,
                      height: 45.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6366F1).withOpacity(0.4),
                            blurRadius: 15,
                            spreadRadius: 5,
                          ),
                          BoxShadow(
                            color: const Color(0xFF8B5CF6).withOpacity(0.3),
                            blurRadius: 25,
                            spreadRadius: 3,
                          ),
                          BoxShadow(
                            color: const Color(0xFFA78BFA).withOpacity(0.2),
                            blurRadius: 35,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 50.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6366F1).withOpacity(0.7),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                          BoxShadow(
                            color: const Color(0xFF8B5CF6).withOpacity(0.5),
                            blurRadius: 30,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6366F1).withOpacity(0.8),
                            blurRadius: 15,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                    ),
                  ],
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    padding: EdgeInsets.all(isSelected ? 4.w : 0),
                    child: Icon(
                      isSelected ? filledIcon : outlinedIcon,
                      color: isSelected
                          ? context.appThemeColors.textPrimary
                          : context.appThemeColors.textSecondary.withOpacity(0.7),
                      size: isSelected ? 28.sp : 24.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              Flexible(
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    color: isSelected
                        ? context.appThemeColors.textPrimary
                        : context.appThemeColors.textSecondary.withOpacity(0.7),
                    fontSize: 11.sp,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    letterSpacing: 0.2,
                  ),
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
