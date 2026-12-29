import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../l10n/app_localizations.dart';
import 'locale_provider.dart';
import 'router.dart';
import 'theme.dart';

class EqubApp extends ConsumerWidget {
  const EqubApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      locale: ref.watch(localeProvider),
      supportedLocales: const [Locale('en'), Locale('am'), Locale('om')],
      localeResolutionCallback: (locale, supportedLocales) {
        if (locale != null) {
          for (final supportedLocale in supportedLocales) {
            if (supportedLocale.languageCode == locale.languageCode) {
              return supportedLocale;
            }
          }
        }
        return const Locale('en');
      },
      localizationsDelegates: const [
        AppLocalizations.delegate,
        _EnglishFallbackMaterialDelegate(),
        _EnglishFallbackCupertinoDelegate(),
        _EnglishFallbackWidgetsDelegate(),
      ],
      routerConfig: router,
    );
  }
}

Locale _frameworkLocale(Locale locale) {
  return locale.languageCode == 'om' ? const Locale('en') : locale;
}

class _EnglishFallbackMaterialDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _EnglishFallbackMaterialDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'en' ||
      locale.languageCode == 'am' ||
      locale.languageCode == 'om';

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      GlobalMaterialLocalizations.delegate.load(_frameworkLocale(locale));

  @override
  bool shouldReload(_EnglishFallbackMaterialDelegate old) => false;
}

class _EnglishFallbackCupertinoDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _EnglishFallbackCupertinoDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'en' ||
      locale.languageCode == 'am' ||
      locale.languageCode == 'om';

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      GlobalCupertinoLocalizations.delegate.load(_frameworkLocale(locale));

  @override
  bool shouldReload(_EnglishFallbackCupertinoDelegate old) => false;
}

class _EnglishFallbackWidgetsDelegate
    extends LocalizationsDelegate<WidgetsLocalizations> {
  const _EnglishFallbackWidgetsDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'en' ||
      locale.languageCode == 'am' ||
      locale.languageCode == 'om';

  @override
  Future<WidgetsLocalizations> load(Locale locale) =>
      GlobalWidgetsLocalizations.delegate.load(_frameworkLocale(locale));

  @override
  bool shouldReload(_EnglishFallbackWidgetsDelegate old) => false;
}
