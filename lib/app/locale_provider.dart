import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const localePreferenceKey = 'languageCode';

final localeProvider = NotifierProvider<LocaleNotifier, Locale?>(
  LocaleNotifier.new,
);

Locale? localeForLanguageCode(String? languageCode) {
  return switch (languageCode) {
    'en' => const Locale('en'),
    'am' => const Locale('am'),
    'om' => const Locale('om'),
    _ => null,
  };
}

class LocaleNotifier extends Notifier<Locale?> {
  LocaleNotifier({this.preferences, this.initialLocale});

  final SharedPreferences? preferences;
  final Locale? initialLocale;

  @override
  Locale? build() =>
      initialLocale ??
      localeForLanguageCode(preferences?.getString(localePreferenceKey));

  Future<void> setLocale(Locale? locale) async {
    final preferences =
        this.preferences ?? await SharedPreferences.getInstance();
    final saved = locale == null
        ? await preferences.remove(localePreferenceKey)
        : await preferences.setString(localePreferenceKey, locale.languageCode);
    if (!saved) {
      throw StateError('Unable to save the selected language.');
    }
    state = locale;
  }
}
