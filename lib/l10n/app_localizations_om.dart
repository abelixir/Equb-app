// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oromo (`om`).
class AppLocalizationsOm extends AppLocalizations {
  AppLocalizationsOm([String locale = 'om']) : super(locale);

  @override
  String get appTitle => 'Equb';

  @override
  String get home => 'Mana';

  @override
  String get groups => 'Gareewwan';

  @override
  String get contributions => 'Gumaacha';

  @override
  String get payouts => 'Kaffaltii';

  @override
  String get profile => 'Piroofaayilii';

  @override
  String comingSoon(String section) {
    return '$section yeroo dhiyootti ni dhufa';
  }

  @override
  String get language => 'Afaan';

  @override
  String get systemDefault => 'Afaan sirnaa';
}
