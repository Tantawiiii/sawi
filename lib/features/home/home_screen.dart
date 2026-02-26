import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../core/di/inject.dart' as di;
import '../../core/localization/app_localizations.dart';
import '../../core/localization/localization_provider.dart';
import '../../core/localization/localization_service.dart';
import '../../core/routing/app_routes.dart';
import '../../core/utils/toast_utils.dart';
import '../auth/login/repository/login_repository.dart';
import '../../core/services/storage_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'dashboard/ui/dashboard_screen.dart';
import 'invoices/ui/invoices_screen.dart';
import 'payments/payments_screen.dart';
import 'payments/cubit/payments_list_cubit.dart';
import 'clients/clients_screen.dart';
import 'products/products_screen.dart';
import 'widgets/custom_bottom_nav_bar.dart';
import 'widgets/dashboard_header_widget.dart';
import 'widgets/company_drawer_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  NavItem _selectedNavItem = NavItem.dashboard;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  void _handleDrawerItemTap(DrawerMenuItem item) {
    switch (item) {
      case DrawerMenuItem.generalSetting:
        Navigator.pushNamed(context, AppRoutes.generalSettings);
        break;
      case DrawerMenuItem.invoiceSetting:
        Navigator.pushNamed(context, AppRoutes.invoiceSettings);
        break;
      case DrawerMenuItem.productSetting:
        Navigator.pushNamed(context, AppRoutes.productSettings);
        break;
      case DrawerMenuItem.taxSetting:
        Navigator.pushNamed(context, AppRoutes.taxSettings);
        break;
      case DrawerMenuItem.userSetting:
        Navigator.pushNamed(context, AppRoutes.userSettings);
        break;
      case DrawerMenuItem.paymentTerms:
        Navigator.pushNamed(context, AppRoutes.paymentTerms);
        break;
    }
  }

  Future<void> _onLogout(BuildContext context) async {
    try {
      final authRepository = di.sl<LoginAuthRepository>();
      await authRepository.logout();
      if (context.mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        context.showSuccessToast(loc.loggedOutSuccessfully);
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.welcome,
          (route) => false,
        );
      }
    } catch (e) {
      if (context.mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        context.showErrorToast(loc.errorLoggingOut);
      }
    }
  }

  Widget _getCurrentScreen() {
    switch (_selectedNavItem) {
      case NavItem.dashboard:
        return const DashboardScreen();
      case NavItem.invoices:
        return const InvoicesScreen();
      case NavItem.payments:
        return BlocProvider(
          create: (context) => di.sl<PaymentsListCubit>(),
          child: const PaymentsScreen(),
        );
      case NavItem.clients:
        return const ClientsScreen();
      case NavItem.products:
        return const ProductsScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final storageService = di.sl<StorageService>();
    final user = storageService.getUser();
    final localizationService = di.sl<LocalizationService>();

    return ListenableBuilder(
      listenable: localizationService,
      builder: (context, _) {
        final currentLocalizations = AppLocalizations(
          localizationService.currentLanguage,
        );

        return LocalizationProvider(
          service: localizationService,
          localizations: currentLocalizations,
          child: Scaffold(
            key: _scaffoldKey,
            backgroundColor: context.appThemeColors.background,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(70.h),
              child: SafeArea(
                child: DashboardHeaderWidget(
                  user: user,
                  onMenuTap: _openDrawer,
                  onProfileTap: () {
                    Navigator.pushNamed(context, AppRoutes.companyProfile);
                  },
                ),
              ),
            ),
            drawer: CompanyDrawerWidget(
              onItemTap: _handleDrawerItemTap,
              onClose: () => Navigator.of(context).pop(),
              onLogoutTap: () => _onLogout(context),
            ),
            body: _getCurrentScreen(),
            bottomNavigationBar: CustomBottomNavBar(
              selectedItem: _selectedNavItem,
              onTap: (item) {
                setState(() {
                  _selectedNavItem = item;
                });
              },
            ),
          ),
        );
      },
    );
  }
}
