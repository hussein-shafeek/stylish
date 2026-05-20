import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/config/local/cache_helper.dart';
import 'package:stylish/config/local/cache_helper_secure.dart';
import 'package:stylish/core/di/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/core/utils/app_bloc_observer.dart';
import 'package:stylish/config/routes/app_routes.dart';
import 'package:stylish/config/local/cache_helper_keys.dart';
import 'package:stylish/stylish_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set status bar style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppColors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set bloc observer
  Bloc.observer = AppBlocObserver();

  // Initialize services
  setupServiceLocator();
  await CacheHelper.initialSharedPreference();
  await CacheHelperSecure.initialSecureStorage();
  // Check login status from secure storage
  final token = await CacheHelperSecure.getData(
    key: CacheHelperKeys.accessToken,
  );
  debugPrint('Token retrieved from secure storage: $token');
  isLoggedIn = token != null && token.isNotEmpty;

  runApp(const StylishApp());
}
