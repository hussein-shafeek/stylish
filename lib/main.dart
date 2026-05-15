import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stylish/core/utils/app_colors.dart';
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

  // TODO: Initialize services when needed
  // await CacheHelper.initialSharedPreference();
  // await CacheHelperSecure.initialSecureStorage();

  runApp(const StylishApp());
}
