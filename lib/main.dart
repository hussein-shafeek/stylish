import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/config/local/cache_helper.dart';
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

  // Initialize services
  await CacheHelper.initialSharedPreference();
  // await CacheHelperSecure.initialSecureStorage();

  runApp(const StylishApp());
}
