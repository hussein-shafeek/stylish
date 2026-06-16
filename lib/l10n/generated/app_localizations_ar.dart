// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'ستايلش';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get prev => 'السابق';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get onboardingTitle1 => 'اختر المنتجات';

  @override
  String get onboardingTitle2 => 'قم بالدفع';

  @override
  String get onboardingTitle3 => 'استلم طلبك';

  @override
  String get onboardingDesc1 =>
      'المنتج هو العنصر المعروض للبيع. يمكن أن يكون المنتج خدمة أو عنصرًا. يمكن أن يكون ماديًا أو في شكل افتراضي أو إلكتروني.';

  @override
  String get onboardingDesc2 =>
      'هناك العديد من طرق الدفع المتاحة. يمكنك اختيار طريقة الدفع التي تناسبك بشكل أفضل.';

  @override
  String get onboardingDesc3 =>
      'الأعمال أو التجارة هي نشاط بيع وشراء، خاصة على نطاق واسع. سيتم توصيل طلبك إلى باب منزلك.';

  @override
  String get pageNotFound => 'الصفحة غير موجودة';

  @override
  String get pageNotFoundDescription =>
      'قد تكون الصفحة التي تبحث عنها تمت إزالتها أو غير متاحة مؤقتًا.';

  @override
  String get goBack => 'العودة';
}
