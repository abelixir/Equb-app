// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get appTitle => 'እቁብ';

  @override
  String get home => 'ዋና ገጽ';

  @override
  String get groups => 'ቡድኖች';

  @override
  String get contributions => 'መዋጮዎች';

  @override
  String get payouts => 'የተራ ክፍያዎች';

  @override
  String get profile => 'መገለጫ';

  @override
  String comingSoon(String section) {
    return '$section በቅርቡ ይመጣል';
  }

  @override
  String get language => 'ቋንቋ';

  @override
  String get systemDefault => 'የስርዓት ቋንቋ';
}
