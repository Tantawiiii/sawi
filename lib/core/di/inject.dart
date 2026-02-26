import 'package:get_it/get_it.dart';
import 'package:sawi/features/auth/login/repository/login_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/auth/login/cubit/login_cubit.dart';
import '../../features/auth/forget_password/repository/forget_password_repository.dart';
import '../../features/auth/forget_password/cubit/forget_password_cubit.dart';
import '../../features/auth/new_password/repository/reset_password_repository.dart';
import '../../features/auth/new_password/cubit/reset_password_cubit.dart';
import '../../features/auth/register/repository/register_repository.dart';
import '../../features/auth/register/cubit/register_cubit.dart';
import '../../features/auth/mfa/repository/mfa_repository.dart';
import '../../features/auth/mfa/cubit/mfa_cubit.dart';
import '../../features/home/invoices/repository/invoice_statistics_repository.dart';
import '../../features/home/invoices/cubit/invoice_statistics_cubit.dart';
import '../../features/home/invoices/repository/invoices_repository.dart';
import '../../features/home/invoices/cubit/invoices_list_cubit.dart';
import '../../features/home/invoices/repository/invoice_details_repository.dart';
import '../../features/home/invoices/cubit/invoice_details_cubit.dart';
import '../../features/home/invoices/repository/create_invoice_repository.dart';
import '../../features/home/invoices/cubit/create_invoice_cubit.dart';
import '../../features/home/clients/repository/clients_repository.dart';
import '../../features/home/clients/cubit/clients_cubit.dart';
import '../../features/home/clients/repository/client_details_repository.dart';
import '../../features/home/clients/cubit/client_details_cubit.dart';
import '../../features/home/clients/cubit/edit_client_cubit.dart';
import '../../features/home/products/repository/products_repository.dart';
import '../../features/home/products/cubit/products_cubit.dart';
import '../../features/home/products/repository/product_details_repository.dart';
import '../../features/home/products/cubit/product_details_cubit.dart';
import '../../features/home/products/cubit/edit_product_cubit.dart';
import '../../features/home/company_profile/repository/company_profile_repository.dart';
import '../../features/home/company_profile/cubit/company_profile_cubit.dart';
import '../../features/home/settings/invoice_settings/repository/invoice_settings_repository.dart';
import '../../features/home/settings/invoice_settings/cubit/invoice_settings_cubit.dart';
import '../../features/home/settings/product_settings/repository/product_settings_repository.dart';
import '../../features/home/settings/product_settings/cubit/product_settings_cubit.dart';
import '../../features/home/settings/tax_settings/repository/tax_settings_repository.dart';
import '../../features/home/settings/tax_settings/cubit/tax_settings_cubit.dart';
import '../../features/home/settings/user_settings/repository/user_settings_repository.dart';
import '../../features/home/settings/payment_terms/repository/payment_terms_repository.dart';
import '../../features/home/dashboard/repository/invoice_status_counts_repository.dart';
import '../../features/home/dashboard/cubits/invoice_status_counts_cubit.dart';
import '../../features/home/payments/repository/payments_repository.dart';
import '../../features/home/payments/cubit/payments_statistics_cubit.dart';
import '../../features/home/payments/cubit/payments_list_cubit.dart';
import '../../features/home/payments/cubit/payment_details_cubit.dart';
import '../../core/localization/localization_service.dart';
import '../../core/theme/theme_service.dart';
import '../network/dio_client.dart';
import '../network/api_service.dart';
import '../services/storage_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ========== Core Services ==========
  // SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Storage Service
  sl.registerLazySingleton(() => StorageService(sl<SharedPreferences>()));

  // ========== Localization ==========
  // Localization Service (must be registered before DioClient)
  sl.registerLazySingleton(() => LocalizationService(sl<StorageService>()));

  // ========== Theme ==========
  sl.registerLazySingleton(() => ThemeService(sl<StorageService>()));

  // ========== Network Services ==========
  // Dio Client
  sl.registerLazySingleton(
    () => DioClient(
      storageService: sl<StorageService>(),
      localizationService: sl<LocalizationService>(),
    ),
  );

  // API Service
  sl.registerLazySingleton(() => ApiService(sl<DioClient>()));

  // ========== Repositories ==========
  // Auth Repository
  sl.registerLazySingleton(
    () => LoginAuthRepository(
      apiService: sl<ApiService>(),
      storageService: sl<StorageService>(),
    ),
  );

  // Forget Password Repository
  sl.registerLazySingleton(
    () => ForgetPasswordRepository(apiService: sl<ApiService>()),
  );

  // Reset Password Repository
  sl.registerLazySingleton(
    () => ResetPasswordRepository(apiService: sl<ApiService>()),
  );

  // Register Repository
  sl.registerLazySingleton(
    () => RegisterRepository(apiService: sl<ApiService>()),
  );

  // MFA Repository
  sl.registerLazySingleton(
    () => MfaRepository(
      apiService: sl<ApiService>(),
      storageService: sl<StorageService>(),
    ),
  );

  // Invoice Statistics Repository
  sl.registerLazySingleton(
    () => InvoiceStatisticsRepository(apiService: sl<ApiService>()),
  );

  // Invoices Repository
  sl.registerLazySingleton(
    () => InvoicesRepository(apiService: sl<ApiService>()),
  );

  // Invoice Details Repository
  sl.registerLazySingleton(
    () => InvoiceDetailsRepository(apiService: sl<ApiService>()),
  );

  // Invoice Settings Repository
  sl.registerLazySingleton(
    () => InvoiceSettingsRepository(
      apiService: sl<ApiService>(),
      storageService: sl<StorageService>(),
    ),
  );

  // Product Settings Repository
  sl.registerLazySingleton(
    () => ProductSettingsRepository(apiService: sl<ApiService>()),
  );

  // Tax Settings Repository
  sl.registerLazySingleton(
    () => TaxSettingsRepository(apiService: sl<ApiService>()),
  );

  // Create Invoice Repository
  sl.registerLazySingleton(
    () => CreateInvoiceRepository(apiService: sl<ApiService>()),
  );

  // Clients Repository
  sl.registerLazySingleton(
    () => ClientsRepository(apiService: sl<ApiService>()),
  );

  // Client Details Repository
  sl.registerLazySingleton(
    () => ClientDetailsRepository(apiService: sl<ApiService>()),
  );

  // Products Repository
  sl.registerLazySingleton(
    () => ProductsRepository(apiService: sl<ApiService>()),
  );

  // Product Details Repository
  sl.registerLazySingleton(
    () => ProductDetailsRepository(apiService: sl<ApiService>()),
  );

  // Company Profile Repository
  sl.registerLazySingleton(
    () => CompanyProfileRepository(apiService: sl<ApiService>()),
  );

  // Invoice Status Counts Repository
  sl.registerLazySingleton(
    () => InvoiceStatusCountsRepository(apiService: sl<ApiService>()),
  );

  // User Settings Repository
  sl.registerLazySingleton(
    () => UserSettingsRepository(apiService: sl<ApiService>()),
  );

  // Payment Terms Repository
  sl.registerLazySingleton(
    () => PaymentTermsRepository(apiService: sl<ApiService>()),
  );

  // Payments Repository
  sl.registerLazySingleton(
    () => PaymentsRepository(apiService: sl<ApiService>()),
  );

  // ========== Cubits ==========
  // Login Cubit
  sl.registerFactory(
    () => LoginCubit(authRepository: sl<LoginAuthRepository>()),
  );

  // Forget Password Cubit
  sl.registerFactory(
    () => ForgetPasswordCubit(repository: sl<ForgetPasswordRepository>()),
  );

  // Reset Password Cubit
  sl.registerFactory(
    () => ResetPasswordCubit(repository: sl<ResetPasswordRepository>()),
  );

  // Register Cubit
  sl.registerFactory(
    () => RegisterCubit(registerRepository: sl<RegisterRepository>()),
  );

  // MFA Cubit
  sl.registerFactory(() => MfaCubit(mfaRepository: sl<MfaRepository>()));

  // Invoice Statistics Cubit (Singleton to preserve loaded state)
  sl.registerLazySingleton(
    () => InvoiceStatisticsCubit(repository: sl<InvoiceStatisticsRepository>()),
  );

  // Invoices List Cubit (Singleton to preserve loaded state)
  sl.registerLazySingleton(
    () => InvoicesListCubit(repository: sl<InvoicesRepository>()),
  );

  // Invoice Details Cubit
  sl.registerFactory(
    () => InvoiceDetailsCubit(repository: sl<InvoiceDetailsRepository>()),
  );

  // Invoice Settings Cubit
  sl.registerFactory(
    () => InvoiceSettingsCubit(
      repository: sl<InvoiceSettingsRepository>(),
      storageService: sl<StorageService>(),
    ),
  );

  // Product Settings Cubit
  sl.registerFactory(
    () => ProductSettingsCubit(repository: sl<ProductSettingsRepository>()),
  );

  // Tax Settings Cubit
  sl.registerFactory(
    () => TaxSettingsCubit(repository: sl<TaxSettingsRepository>()),
  );

  // Create Invoice Cubit
  sl.registerFactory(
    () => CreateInvoiceCubit(repository: sl<CreateInvoiceRepository>()),
  );

  // Clients Cubit (LazySingleton to preserve state when navigating back)
  sl.registerLazySingleton(
    () => ClientsCubit(repository: sl<ClientsRepository>()),
  );

  // Client Details Cubit
  sl.registerFactory(
    () => ClientDetailsCubit(repository: sl<ClientDetailsRepository>()),
  );

  // Edit Client Cubit (fetch client without lang - edit screen only)
  sl.registerFactory(
    () => EditClientCubit(repository: sl<ClientDetailsRepository>()),
  );

  // Products Cubit (LazySingleton to preserve state when navigating back)
  sl.registerLazySingleton(
    () => ProductsCubit(repository: sl<ProductsRepository>()),
  );

  // Product Details Cubit
  sl.registerFactory(
    () => ProductDetailsCubit(repository: sl<ProductDetailsRepository>()),
  );

  // Edit Product Cubit (fetches product without lang for full data)
  sl.registerFactory(
    () => EditProductCubit(repository: sl<ProductDetailsRepository>()),
  );

  // Company Profile Cubit
  sl.registerFactory(
    () => CompanyProfileCubit(repository: sl<CompanyProfileRepository>()),
  );

  // Invoice Status Counts Cubit (LazySingleton to preserve loaded state)
  sl.registerLazySingleton(
    () => InvoiceStatusCountsCubit(
      repository: sl<InvoiceStatusCountsRepository>(),
    ),
  );

  // Payments List Cubit (LazySingleton to preserve loaded state)
  sl.registerLazySingleton(
    () => PaymentsListCubit(repository: sl<PaymentsRepository>()),
  );

  // Payments Statistics Cubit (LazySingleton to preserve loaded state)
  sl.registerLazySingleton(
    () => PaymentsStatisticsCubit(repository: sl<PaymentsRepository>()),
  );

  // Payment Details Cubit
  sl.registerFactory(
    () => PaymentDetailsCubit(repository: sl<PaymentsRepository>()),
  );
}
