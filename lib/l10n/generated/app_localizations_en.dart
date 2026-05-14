// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Stylish';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get prev => 'Prev';

  @override
  String get getStarted => 'Get Started';

  @override
  String get onboardingTitle1 => 'Choose Products';

  @override
  String get onboardingTitle2 => 'Make Payment';

  @override
  String get onboardingTitle3 => 'Get Your Order';

  @override
  String get onboardingDesc1 =>
      'A product is the item offered for sale. A product can be a service or an item. It can be physical or in virtual or cyber form.';

  @override
  String get onboardingDesc2 =>
      'There are many payment methods available. You can choose the payment method that suits you best.';

  @override
  String get onboardingDesc3 =>
      'Business or commerce an activity of buying and selling, especially on a large scale. Your order will be delivered to your door.';

  @override
  String get pageNotFound => 'Page Not Found';

  @override
  String get pageNotFoundDescription =>
      'The page you are looking for might have been removed or is temporarily unavailable.';

  @override
  String get goBack => 'Go Back';
}
