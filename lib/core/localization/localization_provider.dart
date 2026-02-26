import 'package:flutter/material.dart';
import 'localization_service.dart';
import 'app_localizations.dart';

class LocalizationProvider extends InheritedWidget {
  final LocalizationService service;
  final AppLocalizations localizations;

  const LocalizationProvider({
    super.key,
    required this.service,
    required this.localizations,
    required super.child,
  });

  static LocalizationProvider? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<LocalizationProvider>();
  }

  static LocalizationService serviceOf(BuildContext context) {
    final provider = of(context);
    assert(provider != null, 'LocalizationProvider not found in context');
    return provider!.service;
  }

  static AppLocalizations localizationsOf(BuildContext context) {
    final provider = of(context);
    assert(provider != null, 'LocalizationProvider not found in context');
    return provider!.localizations;
  }

  @override
  bool updateShouldNotify(LocalizationProvider oldWidget) {
    return service.currentLanguage != oldWidget.service.currentLanguage;
  }
}

