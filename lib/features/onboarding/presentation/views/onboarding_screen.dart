import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/l10n/generated/app_localizations.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/features/onboarding/data/models/onboarding_model.dart';
import 'package:stylish/features/onboarding/presentation/view_models/onboarding_cubit.dart';
import 'package:stylish/features/onboarding/presentation/view_models/onboarding_state.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  late final OnboardingCubit _cubit;

  late final List<OnboardingModel> _pages;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final l10n = AppLocalizations.of(context)!;
    _pages = [
      OnboardingModel(
        image: AppAssets.onboardingChoose,
        title: l10n.onboardingTitle1,
        description: l10n.onboardingDesc1,
      ),
      OnboardingModel(
        image: AppAssets.onboardingPayment,
        title: l10n.onboardingTitle2,
        description: l10n.onboardingDesc2,
      ),
      OnboardingModel(
        image: AppAssets.onboardingDelivery,
        title: l10n.onboardingTitle3,
        description: l10n.onboardingDesc3,
      ),
    ];
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _cubit = OnboardingCubit();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _cubit.close();
    super.dispose();
  }

  void _onNextPressed() {
    if (_cubit.isLastPage) {
      _navigateToNextScreen();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _navigateToNextScreen() {
    // TODO: Save onboarding completion to cache
    // CacheHelper.setBool(key: AppConstants.onboardingKey, value: true);
    // TODO: Navigate to login when implemented
    // context.goNamed('login');

    // For now, show a snackbar since login isn't implemented yet
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Onboarding completed! Login screen coming soon.'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              // ── Top Section ──────────────────────────────
              _buildTopSection(),

              // ── Page View ────────────────────────────────
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: _cubit.onPageChanged,
                  itemBuilder: (context, index) {
                    return _OnboardingPage(model: _pages[index]);
                  },
                ),
              ),

              // ── Bottom Section ───────────────────────────
              _buildBottomSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopSection() {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // ── Page Indicator ───────────────────────
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '${state.currentPage + 1}',
                      style: AppTextStyles.bold18.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    TextSpan(
                      text: '/${_pages.length}',
                      style: AppTextStyles.semiBold18.copyWith(
                        color: AppColors.textGrey,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Skip Button ──────────────────────────
              AnimatedOpacity(
                opacity: state.currentPage < 2 ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: TextButton(
                  onPressed:
                      state.currentPage < 2 ? _navigateToNextScreen : null,
                  child: Text(
                    AppLocalizations.of(context)!.skip,
                    style: AppTextStyles.semiBold18.copyWith(
                      color: AppColors.onSurface,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomSection() {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // ── Prev Button ──────────────────────────
              TextButton(
                onPressed: state.currentPage > 0
                    ? () {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                        );
                      }
                    : null,
                child: AnimatedOpacity(
                  opacity: state.currentPage > 0 ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 300),
                  child: Text(
                    AppLocalizations.of(context)!.prev,
                    style: AppTextStyles.semiBold18.copyWith(
                      color: AppColors.textGrey,
                    ),
                  ),
                ),
              ),

              // ── Dots Indicator ─────────────────────────
              SmoothPageIndicator(
                controller: _pageController,
                count: _pages.length,
                effect: ExpandingDotsEffect(
                  dotHeight: 8.h,
                  dotWidth: 8.w,
                  expansionFactor: 3,
                  spacing: 6.w,
                  activeDotColor: AppColors.onSurface,
                  dotColor: AppColors.textGrey.withValues(alpha: 0.3),
                ),
              ),

              // ── Next/Get Started Button ────────────────
              TextButton(
                onPressed: _onNextPressed,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Text(
                    state.currentPage == 2
                        ? AppLocalizations.of(context)!.getStarted
                        : AppLocalizations.of(context)!.next,
                    key: ValueKey<int>(state.currentPage),
                    style: AppTextStyles.semiBold18.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ─── Onboarding Page Widget ──────────────────────────────────

class _OnboardingPage extends StatelessWidget {
  final OnboardingModel model;

  const _OnboardingPage({required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          SizedBox(height: 20.h),

          // ── Illustration ─────────────────────────────────
          Expanded(
            flex: 5,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Image.asset(
                model.image,
                fit: BoxFit.contain,
              ),
            ),
          ),

          SizedBox(height: 30.h),

          // ── Title ────────────────────────────────────────
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Text(
                  model.title,
                  style: AppTextStyles.extraBold24.copyWith(
                    color: AppColors.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 12.h),

                // ── Description ──────────────────────────────
                Text(
                  model.description,
                  style: AppTextStyles.regular14.copyWith(
                    color: AppColors.textGrey,
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
