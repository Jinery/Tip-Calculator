// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Tip Calculator';

  @override
  String get totalAmount => 'Price:';

  @override
  String tips(Object amount, Object percent) {
    return 'Tips ($percent)%: $amount';
  }

  @override
  String total(Object total) {
    return 'Total: $total';
  }
}
