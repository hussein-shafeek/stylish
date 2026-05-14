import 'package:flutter/services.dart';
import 'package:stylish/core/utils/app_colors.dart';

class AppConstants {
  AppConstants._();

  // ─── Auth ──────────────────────────────────────────────────
  static String accessToken = '';

  // ─── Asset Paths ───────────────────────────────────────────
  static const String pathForImages = 'assets/images/';
  static const String pathForSvg = 'assets/svg/';

  // ─── Cache Keys ────────────────────────────────────────────
  static const String onboardingKey = 'onboarding_completed';

  // ─── System UI ─────────────────────────────────────────────
  static const SystemUiOverlayStyle systemUiOverlayStyleLight =
      SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        statusBarColor: AppColors.transparent,
      );

  static const SystemUiOverlayStyle systemUiOverlayStyleDark =
      SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.dark,
      );

  // TODO: Uncomment when authentication is implemented
  // static AuthenticationModel? authenticationModel;
  // static bool hasPermission(PermissionEnum permission) {
  //   return authenticationModel?.permissions.contains(permission.labelValue) ?? false;
  // }
}
