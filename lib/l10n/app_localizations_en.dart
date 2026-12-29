// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Equb';

  @override
  String get home => 'Home';

  @override
  String get groups => 'Groups';

  @override
  String get contributions => 'Contributions';

  @override
  String get payouts => 'Payouts';

  @override
  String get profile => 'Profile';

  @override
  String comingSoon(String section) {
    return '$section coming soon';
  }

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System default';
}
