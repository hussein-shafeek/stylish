import 'package:flutter/material.dart';
import 'package:stylish/config/local/cache_helper.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/config/routes/routes.dart';
import 'package:stylish/core/animations/page_fade_transition.dart';
import 'package:stylish/features/onboarding/presentation/views/onboarding_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/features/auth/presentation/view_models/forgot_password/forgot_password_cubit.dart';
import 'package:stylish/features/auth/presentation/views/login_screen.dart';
import 'package:stylish/features/auth/presentation/views/register_screen.dart';
import 'package:stylish/features/auth/presentation/views/forgot_password_screen.dart';
import 'package:stylish/features/get_started/presentation/views/get_started_view.dart';
import 'package:stylish/features/home/presentation/views/home_screen.dart';
import 'package:stylish/core/errors/custom_error_view_for_app_router.dart';
import 'package:stylish/features/auth/presentation/view_models/login/login_cubit.dart';
import 'package:stylish/features/auth/presentation/view_models/register/register_cubit.dart';
import 'package:stylish/features/auth/data/repos/auth_repo.dart';
import 'package:stylish/core/di/service_locator.dart';
import 'package:stylish/features/checkout/presentation/views/map_address_picker_view.dart';
import 'package:stylish/features/checkout/presentation/views/shopping_bag_view.dart';
import 'package:stylish/features/checkout/presentation/views/checkout_delivery_view.dart';
import 'package:stylish/features/checkout/presentation/views/checkout_payment_view.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

bool isLoggedIn = false;

final GoRouter router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: CacheHelper.getBool(key: 'seen_onboarding') == true
      ? (isLoggedIn ? Routes.homeView : Routes.loginView)
      : Routes.onboardingView,
  errorBuilder: (context, state) =>
      CustomErrorViewForAppRouter(path: state.uri.toString()),
  routes: [
    GoRoute(
      path: Routes.onboardingView,
      name: 'onboarding',
      pageBuilder: (context, state) {
        return PageFadeTransitionRouter(
          key: state.pageKey,
          child: const OnboardingScreen(),
        );
      },
    ),

    GoRoute(
      path: Routes.loginView,
      name: 'login',
      pageBuilder: (context, state) {
        return PageFadeTransitionRouter(
          key: state.pageKey,
          child: BlocProvider(
            create: (context) => LoginCubit(getIt<AuthRepo>()),
            child: const LoginScreen(),
          ),
        );
      },
    ),
    GoRoute(
      path: Routes.signUpView,
      name: 'sign_up',
      pageBuilder: (context, state) {
        return PageFadeTransitionRouter(
          key: state.pageKey,
          child: BlocProvider(
            create: (context) => RegisterCubit(getIt<AuthRepo>()),
            child: const RegisterScreen(),
          ),
        );
      },
    ),
    GoRoute(
      path: Routes.forgotPasswordView,
      name: 'forgot_password',
      pageBuilder: (context, state) {
        return PageFadeTransitionRouter(
          key: state.pageKey,
          child: BlocProvider(
            create: (context) => ForgotPasswordCubit(),
            child: const ForgotPasswordScreen(),
          ),
        );
      },
    ),
    GoRoute(
      path: Routes.getStartedView,
      name: 'get_started',
      pageBuilder: (context, state) {
        return PageFadeTransitionRouter(
          key: state.pageKey,
          child: const GetStartedView(),
        );
      },
    ),
    GoRoute(
      path: Routes.homeView,
      name: 'home',
      pageBuilder: (context, state) {
        return PageFadeTransitionRouter(
          key: state.pageKey,
          child: const HomeScreen(),
        );
      },
    ),
    GoRoute(
      path: Routes.shoppingBagView,
      name: 'shopping_bag',
      pageBuilder: (context, state) {
        return PageFadeTransitionRouter(
          key: state.pageKey,
          child: const ShoppingBagView(),
        );
      },
    ),
    GoRoute(
      path: Routes.checkoutDeliveryView,
      name: 'checkout_delivery',
      pageBuilder: (context, state) {
        return PageFadeTransitionRouter(
          key: state.pageKey,
          child: const CheckoutDeliveryView(),
        );
      },
    ),
    GoRoute(
      path: Routes.checkoutPaymentView,
      name: 'checkout_payment',
      pageBuilder: (context, state) {
        return PageFadeTransitionRouter(
          key: state.pageKey,
          child: const CheckoutPaymentView(),
        );
      },
    ),
    GoRoute(
      path: Routes.mapAddressPickerView,
      builder: (context, state) => const MapAddressPickerView(),
    ),
  ],
);
