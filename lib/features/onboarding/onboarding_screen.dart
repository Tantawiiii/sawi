import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constant/app_assets.dart';
import '../../core/di/inject.dart' as di;
import '../../core/localization/app_localizations.dart';
import '../../core/localization/localization_provider.dart';
import '../../core/localization/localization_service.dart';
import '../../core/routing/app_routes.dart';
import 'models/onboarding_page_data.dart';
import 'widgets/onboarding_page.dart';
import 'widgets/onboarding_bottom_controls.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  late final ValueNotifier<int> _currentIndexNotifier;

  int _currentIndex = 0;

  List<OnboardingPageData> _getPages(AppLocalizations localizations) {
    return [
      OnboardingPageData(
        topTitle: localizations.onboarding1Title,
        topHighlight: localizations.onboarding1Highlight,
        imagePath: AppAssets.onboarding1,
        cardTitle: localizations.onboarding1CardTitle,
        cardBody: localizations.onboarding1CardBody,
        primaryButtonLabel: localizations.next,
      ),
      OnboardingPageData(
        topTitle: localizations.onboarding2Title,
        topHighlight: localizations.onboarding2Highlight,
        imagePath: AppAssets.onboarding2,
        cardTitle: localizations.onboarding2CardTitle,
        cardBody: localizations.onboarding2CardBody,
        primaryButtonLabel: localizations.next,
      ),
      OnboardingPageData(
        topTitle: localizations.onboarding3Title,
        topHighlight: localizations.onboarding3Highlight,
        imagePath: AppAssets.onboarding3,
        cardTitle: localizations.onboarding3CardTitle,
        cardBody: localizations.onboarding3CardBody,
        primaryButtonLabel: localizations.getStarted,
      ),
    ];
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1.0);
    _currentIndexNotifier = ValueNotifier<int>(0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _currentIndexNotifier.dispose();
    super.dispose();
  }

  void _onNext(List<OnboardingPageData> pages) {
    if (_currentIndex == pages.length - 1) {
      _goToAuth();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
    );
  }

  void _onSkip() {
    _goToAuth();
  }

  void _goToAuth() {
    Navigator.of(context).pushReplacementNamed(AppRoutes.welcome);
  }

  @override
  Widget build(BuildContext context) {
    final localizationService = di.sl<LocalizationService>();
    
    return ListenableBuilder(
      listenable: localizationService,
      builder: (context, _) {
        final currentLocalizations = AppLocalizations(
          localizationService.currentLanguage,
        );
        final pages = _getPages(currentLocalizations);
        
        return LocalizationProvider(
          service: localizationService,
          localizations: currentLocalizations,
          child: Scaffold(
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: pages.length,
                        physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics(),
                        ),
                        onPageChanged: (index) {
                          _currentIndex = index;
                          _currentIndexNotifier.value = index;
                          setState(() {});
                        },
                        itemBuilder: (context, index) {
                          final page = pages[index];
                          return RepaintBoundary(
                            child: OnboardingPage(
                              page: page,
                              pageIndex: index,
                              currentIndex: _currentIndex,
                            ),
                          );
                        },
                      ),
                    ),
                    ValueListenableBuilder<int>(
                      valueListenable: _currentIndexNotifier,
                      builder: (context, index, child) {
                        return RepaintBoundary(
                          child: OnboardingBottomControls(
                            currentIndex: index,
                            pageCount: pages.length,
                            isLastPage: index == pages.length - 1,
                            onNext: () => _onNext(pages),
                            onSkip: _onSkip,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
