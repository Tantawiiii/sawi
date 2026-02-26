import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/constant/app_texts.dart';
import 'core/di/inject.dart' as di;
import 'core/localization/app_localizations.dart';
import 'core/localization/localization_provider.dart';
import 'core/localization/localization_service.dart';
import 'core/network/dio_client.dart';
import 'core/routing/app_router.dart';
import 'core/routing/app_routes.dart';
import 'core/services/auth_service.dart';
import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.immersiveSticky,
  );

  await di.init();

  final storageService = di.sl<StorageService>();
  final dioClient = di.sl<DioClient>();
  final token = storageService.getAccessToken();

  if (token != null) {
    dioClient.setAuthToken(token);
  }

  runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late LocalizationService _localizationService;
  late ThemeService _themeService;

  @override
  void initState() {
    super.initState();
    _localizationService = di.sl<LocalizationService>();
    _themeService = di.sl<ThemeService>();
    _localizationService.addListener(_onChanged);
    _themeService.addListener(_onChanged);
  }

  @override
  void dispose() {
    _localizationService.removeListener(_onChanged);
    _themeService.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, child) {
        return ListenableBuilder(
          listenable: Listenable.merge([_localizationService, _themeService]),
          builder: (context, _) {
            final localizations = AppLocalizations(_localizationService.currentLanguage);

            return LocalizationProvider(
              service: _localizationService,
              localizations: localizations,
              child: MaterialApp(
                navigatorKey: AuthService.navigatorKey,
                title: AppTexts.appTitle,
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: _themeService.themeMode,
                locale: _localizationService.currentLocale,
                supportedLocales: const [
                  Locale('en'),
                  Locale('ar'),
                ],
                localizationsDelegates: [
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                onGenerateRoute: onGenerateAppRoute,
                initialRoute: AppRoutes.splash,
              ),
            );
          },
        );
      },
    );
  }
}
