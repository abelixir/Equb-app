import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/locale_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  final initialLocale = localeForLanguageCode(
    preferences.getString(localePreferenceKey),
  );

  runApp(
    ProviderScope(
      overrides: [
        localeProvider.overrideWith(
          () => LocaleNotifier(
            preferences: preferences,
            initialLocale: initialLocale,
          ),
        ),
      ],
      child: const EqubApp(),
    ),
  );
}
