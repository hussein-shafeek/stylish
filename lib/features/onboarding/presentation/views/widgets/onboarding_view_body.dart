import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/config/local/cache_helper.dart';
import 'package:stylish/features/onboarding/data/models/onboarding_model.dart';
import 'package:stylish/features/onboarding/presentation/view_models/onboarding_cubit.dart';
import 'package:stylish/features/onboarding/presentation/views/widgets/onboarding_bottom_section.dart';
import 'package:stylish/features/onboarding/presentation/views/widgets/onboarding_list.dart';
import 'package:stylish/features/onboarding/presentation/views/widgets/onboarding_page_item.dart';
import 'package:stylish/features/onboarding/presentation/views/widgets/onboarding_top_section.dart';

class OnboardingViewBody extends StatefulWidget {
  const OnboardingViewBody({super.key});

  @override
  State<OnboardingViewBody> createState() => _OnboardingViewBodyState();
}

class _OnboardingViewBodyState extends State<OnboardingViewBody> {
  late final PageController _pageController;
  late final List<OnboardingModel> _pages;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _pages = getOnboardingList(context);
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNextPressed() {
    final cubit = context.read<OnboardingCubit>();
    if (cubit.isLastPage) {
      _navigateToNextScreen();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _navigateToNextScreen() {
    CacheHelper.setBool(key: 'seen_onboarding', value: true).then((_) {
      if (mounted) {
        context.goNamed('login');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // ── Top Section ──────────────────────────────
          OnboardingTopSection(
            totalPages: _pages.length,
            onSkipPressed: _navigateToNextScreen,
          ),

          // ── Page View ────────────────────────────────
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              onPageChanged: context.read<OnboardingCubit>().onPageChanged,
              itemBuilder: (context, index) {
                return OnboardingPageItem(model: _pages[index]);
              },
            ),
          ),

          // ── Bottom Section ───────────────────────────
          OnboardingBottomSection(
            pageController: _pageController,
            totalPages: _pages.length,
            onNextPressed: _onNextPressed,
          ),
        ],
      ),
    );
  }
}
