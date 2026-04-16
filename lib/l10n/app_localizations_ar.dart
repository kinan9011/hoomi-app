// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'هومي';

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get loginAgain => 'تسجيل الدخول مرة أخرى';

  @override
  String get nothingHereYet => 'لا يوجد شيء هنا بعد';

  @override
  String get getStartedBody => 'ابدأ بإضافة أول عنصر لك.';

  @override
  String get networkError =>
      'لا يوجد اتصال بالإنترنت. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get sessionExpired =>
      'انتهت صلاحية جلستك. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String get serverError =>
      'حدث خطأ ما من جانبنا. يرجى المحاولة مرة أخرى قريباً.';

  @override
  String get validationError => 'تحقق من مدخلاتك وحاول مرة أخرى.';
}
