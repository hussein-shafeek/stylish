import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/config/routes/routes.dart';
import 'package:stylish/core/animations/page_fade_transition.dart';
import 'package:stylish/features/splash/presentation/views/splash_screen.dart';
import 'package:stylish/features/onboarding/presentation/views/onboarding_screen.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

final GoRouter router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: Routes.splashView,
  errorBuilder: (context, state) {
    return Scaffold(
      body: Center(
        child: Text(
          'Page not found: ${state.error}',
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  },
  routes: [
    GoRoute(
      path: Routes.splashView,
      name: 'splash',
      pageBuilder: (context, state) {
        return PageFadeTransitionRouter(
          key: state.pageKey,
          child: const SplashScreen(),
        );
      },
    ),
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

    // TODO: Add routes as features are implemented
    // GoRoute(
    //   path: Routes.loginView,
    //   name: 'login',
    //   pageBuilder: (context, state) {
    //     return PageFadeTransitionRouter(
    //       key: state.pageKey,
    //       child: BlocProvider(
    //         create: (context) => getIt.get<LoginCubit>(),
    //         child: const LoginScreen(),
    //       ),
    //     );
    //   },
    // ),
  ],
);
