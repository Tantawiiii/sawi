import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sawi/core/constant/app_assets.dart';

import '../../../core/constant/app_colors.dart';
import '../../../core/di/inject.dart' as di;
import '../../../core/localization/localization_provider.dart';
import '../../../core/localization/widgets/language_switcher_widget.dart';
import '../../../core/theme/theme_service.dart';

enum DrawerMenuItem {
  generalSetting,
  invoiceSetting,
  productSetting,
  taxSetting,
  userSetting,
  paymentTerms,
}

class CompanyDrawerWidget extends StatelessWidget {
  final Function(DrawerMenuItem)? onItemTap;
  final VoidCallback? onClose;
  final VoidCallback? onLogoutTap;

  const CompanyDrawerWidget({
    super.key,
    this.onItemTap,
    this.onClose,
    this.onLogoutTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Drawer(
      backgroundColor: scheme.surface,
      width: MediaQuery.of(context).size.width * 0.85,
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            SizedBox(height: 32.h),
            Expanded(child: _buildMenuItems(context)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _buildThemeSwitcher(context),
            ),
            SizedBox(height: 16.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: LanguageSwitcherWidget(),
            ),
            SizedBox(height: 16.h),
            _buildLogoutButton(context),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeSwitcher(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final scheme = Theme.of(context).colorScheme;
    final themeService = di.sl<ThemeService>();
    return ListenableBuilder(
      listenable: themeService,
      builder: (context, _) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              Icon(
                themeService.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                color: scheme.onSurface,
                size: 24.sp,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  loc.darkMode,
                  style: TextStyle(
                    color: scheme.onSurface,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Switch(
                value: themeService.isDarkMode,
                onChanged: (_) => themeService.toggleTheme(),
                activeTrackColor: AppColors.primary.withValues(alpha: 0.5),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Center(
            child: Image.asset(AppAssets.sawiLogo, width: 140),
          ),
          IconButton(
            icon: Container(
              width: 36.w,
              height: 36.h,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.close,
                color: scheme.onSurface,
                size: 20.sp,
              ),
            ),
            onPressed: onClose ?? () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItems(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final menuItems = [
      _MenuItemData(
        icon: Icons.settings,
        title: loc.generalSetting,
        item: DrawerMenuItem.generalSetting,
      ),
      _MenuItemData(
        icon: Icons.description,
        title: loc.invoiceSetting,
        item: DrawerMenuItem.invoiceSetting,
      ),
      _MenuItemData(
        icon: Icons.inventory_2,
        title: loc.productSetting,
        item: DrawerMenuItem.productSetting,
      ),
      _MenuItemData(
        icon: Icons.percent,
        title: loc.taxSetting,
        item: DrawerMenuItem.taxSetting,
      ),
      _MenuItemData(
        icon: Icons.people,
        title: loc.userSetting,
        item: DrawerMenuItem.userSetting,
      ),
      _MenuItemData(
        icon: Icons.account_balance_wallet,
        title: loc.paymentTerms,
        item: DrawerMenuItem.paymentTerms,
      ),
    ];

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        final menuItem = menuItems[index];
        return _buildMenuItem(
          context,
          icon: menuItem.icon,
          title: menuItem.title,
          onTap: () {
            Navigator.of(context).pop();
            onItemTap?.call(menuItem.item);
          },
        );
      },
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Icon(icon, color: scheme.onSurface, size: 24.sp),
                SizedBox(width: 16.w),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: scheme.onSurface,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: scheme.onSurfaceVariant,
                  size: 20.sp,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.of(context).pop();
            onLogoutTap?.call();
          },
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            decoration: BoxDecoration(
              color: AppColors.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: AppColors.error.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.logout, color: AppColors.error, size: 24.sp),
                SizedBox(width: 12.w),
                Text(
                  loc.logout,
                  style: TextStyle(
                    color: AppColors.error,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuItemData {
  final IconData icon;
  final String title;
  final DrawerMenuItem item;

  _MenuItemData({required this.icon, required this.title, required this.item});
}
