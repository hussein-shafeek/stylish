import 'package:stylish/core/utils/app_constants.dart';

/// Centralized asset paths for the Stylish app.
abstract class AppAssets {
  // ─── Images ────────────────────────────────────────────────
  static const String logo = '${AppConstants.pathForImages}logo.png';
  static const String onboardingChoose =
      '${AppConstants.pathForImages}onboarding_choose.png';
  static const String onboardingPayment =
      '${AppConstants.pathForImages}onboarding_payment.png';
  static const String onboardingDelivery =
      '${AppConstants.pathForImages}onboarding_delivery.png';

  static const String errorView = '${AppConstants.pathForImages}error_view.png';

  // TODO: Add more assets as features are implemented

  // ─── SVG ───────────────────────────────────────────────────
  // TODO: Add SVG assets when needed
  // static const String search = '${AppConstants.pathForSvg}search.svg';
  // static const String cart = '${AppConstants.pathForSvg}cart.svg';
  // static const String heart = '${AppConstants.pathForSvg}heart.svg';
}
