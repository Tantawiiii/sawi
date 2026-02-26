final class ApiConstants {
  ApiConstants._();

  static const String baseUrl =
      'https://sawi-api.brandboost-eg.com/api/v1/company';

  // Auth Endpoints
  static const String login = '/login';
  static const String logout = '/logout';
  static const String forgetPassword = '/forget-password';
  static const String resetPassword = '/reset-password';
  static const String verifyOtp = '/verify-otp';
  static const String resendOtp = '/resend-otp';
  static const String mfa = '/mfa';
  static const String verifyMfa = '/verify-mfa';
  static const String verify2fa = '/verify-2fa';
  static const String refreshToken = '/refresh-token';

  // Register Endpoints
  static const String register = '/register';
  static const String companyTypes = '/company-types';
  static const String companySizes = '/company-sizes';
  static const String revenueRanges = '/revenue-ranges';
  static const String cities = '/cities';
  static const String banks = '/banks';
  static const String businessActivities = '/business-activities';

  // Invoice Endpoints
  static const String invoicesStatistics = '/invoices-statistics';
  static const String invoices = '/invoices';
  static const String archiveInvoices = '/archive-invoices';
  static const String invoiceStatusCounts = '/dashboard/invoices/status-counts';

  // Clients Endpoints
  static const String clients = '/clients';

  // Products Endpoints
  static const String products = '/products';
  static const String taxSettings = '/tax-settings';
  static const String productSettings = '/product-settings';
  static const String productTypes = '/product-types';
  static const String unitMeasures = '/unit-measures';

  // Company Profile Endpoints
  static const String companyProfile = '/company-profile';
  static const String updateCompanyProfile = '/update-company-profile';

  /// Base URL for storage assets (e.g. company logos).
  /// API returns e.g. "company_logos/xxx.png" → full URL: [storageBaseUrl] + path = https://.../storage/company_logos/xxx.png
  static const String storageBaseUrl =
      'https://sawi-api.brandboost-eg.com/storage/';

  // User Settings Endpoints
  static const String companyUserProfile = '/company-user-profile';
  static const String companyUsers = '/company-users';
  static const String confirm2FA = '/company-users/confirm-2fa';

  // Payment Terms Endpoints
  static const String paymentTerms = '/payment-terms';

  // Payments Endpoints
  static const String payments = '/payments';
  static const String archivePayments = '/archive-payments';
  static const String paymentTransactions = '/payment-transactions';
  static const String paymentsStatistics = '/payments-statistics';
}
