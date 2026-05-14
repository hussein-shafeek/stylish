import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/onboarding/presentation/views/widgets/onboarding_dots_indicator.dart';
import 'package:stylish/features/onboarding/presentation/views/widgets/onboarding_next_button.dart';
import 'package:stylish/features/onboarding/presentation/views/widgets/onboarding_prev_button.dart';

class OnboardingBottomSection extends StatelessWidget {
  final PageController pageController;
  final int totalPages;
  final VoidCallback onNextPressed;

  const OnboardingBottomSection({
    super.key,
    required this.pageController,
    required this.totalPages,
    required this.onNextPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 22.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          OnboardingPrevButton(pageController: pageController),
          OnboardingDotsIndicator(
            pageController: pageController,
            totalPages: totalPages,
          ),
          OnboardingNextButton(
            onNextPressed: onNextPressed,
            totalPages: totalPages,
          ),
        ],
      ),
    );
  }
}
