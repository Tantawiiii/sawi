import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constant/app_assets.dart';
import '../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../core/di/inject.dart' as di;
import '../../core/localization/app_localizations.dart';
import '../../core/localization/localization_provider.dart';
import '../../core/localization/localization_service.dart';
import '../../core/localization/widgets/language_switcher_widget.dart';
import '../../core/routing/app_routes.dart';
import '../../core/shared/widgets/liquid_glass_button.dart';
import '../../core/shared/widgets/primary_button.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _imageController;
  late AnimationController _buttonController;

  late Animation<double> _logoFadeAnimation;
  late Animation<Offset> _logoSlideAnimation;
  late Animation<double> _titleFadeAnimation;
  late Animation<Offset> _titleSlideAnimation;
  late Animation<double> _descriptionFadeAnimation;
  late Animation<Offset> _descriptionSlideAnimation;
  late Animation<double> _imageFadeAnimation;
  late Animation<double> _imageScaleAnimation;
  late Animation<double> _buttonFadeAnimation;
  late Animation<Offset> _buttonSlideAnimation;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _logoFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _logoController, curve: Curves.easeOut));
    _logoSlideAnimation =
        Tween<Offset>(begin: const Offset(0, -0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _logoController, curve: Curves.easeOutCubic),
        );

    _textController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );
    _titleFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    _titleSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _textController,
            curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
          ),
        );
    _descriptionFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );
    _descriptionSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _textController,
            curve: const Interval(0.4, 1.0, curve: Curves.easeOutCubic),
          ),
        );

    _imageController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _imageFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _imageController, curve: Curves.easeOut));
    _imageScaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _imageController, curve: Curves.easeOutCubic),
    );

    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _buttonFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.easeOut),
    );
    _buttonSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _buttonController,
            curve: Curves.easeOutCubic,
          ),
        );

    _logoController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      _textController.forward();
    });
    Future.delayed(const Duration(milliseconds: 400), () {
      _imageController.forward();
    });
    Future.delayed(const Duration(milliseconds: 600), () {
      _buttonController.forward();
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _imageController.dispose();
    _buttonController.dispose();
    super.dispose();
  }

  void _onLogin(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.login);
  }

  void _onCreateAccount(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.signup);
  }

  @override
  Widget build(BuildContext context) {
    final localizationService = di.sl<LocalizationService>();
    
    return ListenableBuilder(
      listenable: localizationService,
      builder: (context, _) {
        final currentLocalizations = AppLocalizations(localizationService.currentLanguage);
        
        return Scaffold(
          body: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: LocalizationProvider(
                      service: localizationService,
                      localizations: currentLocalizations,
                      child: const LanguageSwitcherWidget(isCompact: true),
                    ),
                  ),
                ),
                SlideTransition(
                  position: _logoSlideAnimation,
                  child: FadeTransition(
                    opacity: _logoFadeAnimation,
                    child: Image.asset(
                      AppAssets.sawiLogo,
                      height: 32.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: 40.h),

                SlideTransition(
                  position: _titleSlideAnimation,
                  child: FadeTransition(
                    opacity: _titleFadeAnimation,
                    child: Text(
                      currentLocalizations.welcomeToSawi,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 32.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                SlideTransition(
                  position: _descriptionSlideAnimation,
                  child: FadeTransition(
                    opacity: _descriptionFadeAnimation,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        currentLocalizations.welcomeDescription,
                        style: TextStyle(
                          color: context.appThemeColors.textSecondary,
                          fontSize: 15.sp,
                          height: 1.5,
                          letterSpacing: -0.2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),

                Expanded(
                  child: ScaleTransition(
                    scale: _imageScaleAnimation,
                    child: FadeTransition(
                      opacity: _imageFadeAnimation,
                      child: Image.asset(AppAssets.welcome, fit: BoxFit.contain),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),

                SlideTransition(
                  position: _buttonSlideAnimation,
                  child: FadeTransition(
                    opacity: _buttonFadeAnimation,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          PrimaryButton(
                            title: currentLocalizations.login,
                            onPressed: () => _onLogin(context),
                            backgroundColor: const Color(0xFF2020FF),
                            foregroundColor: AppColors.textOnPrimary,
                            borderRadius: 16.r,
                          ),
                          SizedBox(height: 16.h),
                          LiquidGlassButton(
                            title: currentLocalizations.createAccount,
                            onPressed: () => _onCreateAccount(context),
                            borderRadius: 16.r,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
