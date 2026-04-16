// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Hoomi';

  @override
  String get loading => 'Loading content...';

  @override
  String get retry => 'Retry';

  @override
  String get loginAgain => 'Log in again';

  @override
  String get nothingHereYet => 'Nothing here yet';

  @override
  String get getStartedBody => 'Get started by adding your first item.';

  @override
  String get networkError =>
      'No internet connection. Check your network and try again.';

  @override
  String get sessionExpired => 'Your session expired. Please log in again.';

  @override
  String get serverError =>
      'Something went wrong on our end. Please try again shortly.';

  @override
  String get validationError => 'Check your input and try again.';
}
