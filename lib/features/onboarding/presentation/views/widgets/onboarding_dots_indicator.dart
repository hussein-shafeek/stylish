import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:stylish/core/utils/app_colors.dart';

class OnboardingDotsIndicator extends StatelessWidget {
  final PageController pageController;
  final int totalPages;

  const OnboardingDotsIndicator({
    super.key,
    required this.pageController,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: pageController,
      count: totalPages,
      effect: ExpandingDotsEffect(
        dotHeight: 10.h,
        dotWidth: 10.w,
        expansionFactor: 4,
        spacing: 10.w,
        activeDotColor: AppColors.onSurface,
        dotColor: AppColors.textGrey.withValues(alpha: 0.2),
      ),
    );
  }
}
