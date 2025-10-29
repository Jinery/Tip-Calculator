// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Калькулятор чаевых';

  @override
  String get totalAmount => 'Счёт:';

  @override
  String tips(Object amount, Object percent) {
    return 'Чаевые ($percent)%: $amount';
  }

  @override
  String total(Object total) {
    return 'Итого к оплате: $total';
  }
}
