import 'package:flutter/material.dart';

import '../../features/auth/login/ui/login_screen.dart';
import '../../features/auth/forget_password/forget_password.dart';
import '../../features/auth/mfa/mfa_screen.dart';
import '../../features/auth/new_password/new_password_screen.dart';
import '../../features/auth/register/register_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/home/settings/general_settings/general_settings_screen.dart';
import '../../features/home/settings/invoice_settings/invoice_settings_screen.dart';
import '../../features/home/settings/payment_terms/payment_terms_screen.dart';
import '../../features/home/settings/product_settings/product_settings_screen.dart';
import '../../features/home/settings/tax_settings/tax_settings_screen.dart';
import '../../features/home/settings/user_settings/user_settings_screen.dart';
import '../../features/home/invoices/ui/invoice_details_screen.dart';
import '../../features/home/invoices/ui/create_invoice_screen.dart';
import '../../features/home/clients/ui/client_details_screen.dart';
import '../../features/home/products/ui/product_details_screen.dart';
import '../../features/home/products/ui/create_product_screen.dart';
import '../../features/home/company_profile/ui/company_profile_screen.dart';
import '../../features/home/payments/ui/payment_details_screen.dart';
import '../../features/home/payments/ui/archive_payments_screen.dart';
import '../../features/home/invoices/ui/archive_invoices_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/welcome/welcome_screen.dart';

import '../localization/localization_provider.dart';
import 'app_routes.dart';

Route<dynamic> onGenerateAppRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.splash:
      return _page(const SplashScreen());
    case AppRoutes.onboarding:
      return _page(const OnboardingScreen());
    case AppRoutes.welcome:
      return _page(const WelcomeScreen());
    case AppRoutes.login:
      return _page(const LoginScreen());
    case AppRoutes.signup:
      return _page(const RegisterScreen());
    case AppRoutes.forgetPassword:
      return _page(const ForgetPassword());
    case AppRoutes.mfa:
      return _page(const MfaScreen());
    case AppRoutes.newPassword:
      final email = settings.arguments as String?;
      return _page(NewPasswordScreen(email: email ?? ''));
    case AppRoutes.home:
      return _page(const HomeScreen());
    case AppRoutes.generalSettings:
      return _page(const GeneralSettingsScreen());
    case AppRoutes.invoiceSettings:
      return _page(const InvoiceSettingsScreen());
    case AppRoutes.productSettings:
      return _page(const ProductSettingsScreen());
    case AppRoutes.taxSettings:
      return _page(const TaxSettingsScreen());
    case AppRoutes.userSettings:
      return _page(const UserSettingsScreen());
    case AppRoutes.paymentTerms:
      return _page(const PaymentTermsScreen());
    case AppRoutes.invoiceDetails:
      final invoiceId = settings.arguments as int?;
      if (invoiceId == null) {
        return _page(Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: Text(
                LocalizationProvider.localizationsOf(context).invoiceIdRequired,
                style: TextStyle(color: Colors.red),
              ),
            ),
          ),
        ));
      }
      return _page(InvoiceDetailsScreen(invoiceId: invoiceId));
    case AppRoutes.createInvoice:
      return _page(const CreateInvoiceScreen());
    case AppRoutes.clientDetails:
      final clientId = settings.arguments as int?;
      if (clientId == null) {
        return _page<bool?>(Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: Text(
                LocalizationProvider.localizationsOf(context).clientIdRequired,
                style: TextStyle(color: Colors.red),
              ),
            ),
          ),
        ));
      }
      return _page<bool?>(ClientDetailsScreen(clientId: clientId));
    case AppRoutes.productDetails:
      final productId = settings.arguments as int?;
      if (productId == null) {
        return _page(Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: Text(
                LocalizationProvider.localizationsOf(context).productIdRequired,
                style: TextStyle(color: Colors.red),
              ),
            ),
          ),
        ));
      }
      return _page(ProductDetailsScreen(productId: productId));
    case AppRoutes.createProduct:
      return _page<bool?>(const CreateProductScreen());
    case AppRoutes.companyProfile:
      return _page(const CompanyProfileScreen());
    case AppRoutes.paymentDetails:
      final paymentId = settings.arguments as int?;
      if (paymentId == null) {
        return _page(Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: Text(
                LocalizationProvider.localizationsOf(context).paymentIdRequired,
                style: TextStyle(color: Colors.red),
              ),
            ),
          ),
        ));
      }
      return _page(PaymentDetailsScreen(paymentId: paymentId));
    case AppRoutes.archiveInvoices:
      return _page(const ArchiveInvoicesScreen());
    case AppRoutes.archivePayments:
      return _page(const ArchivePaymentsScreen());

    default:
      return _page(Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: Text(
              LocalizationProvider.localizationsOf(context).routeNotFound,
            ),
          ),
        ),
      ));
  }
}

PageRouteBuilder<T> _page<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 260),
    reverseTransitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (_, animation, secondaryAnimation) =>
        FadeTransition(opacity: animation, child: page),
    transitionsBuilder: (_, animation, secondaryAnimation, child) {
      final offsetAnimation = Tween<Offset>(
        begin: const Offset(0.08, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
      return SlideTransition(
        position: offsetAnimation,
        child: FadeTransition(opacity: animation, child: child),
      );
    },
  );
}
