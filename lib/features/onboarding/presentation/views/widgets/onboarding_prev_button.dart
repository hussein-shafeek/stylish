import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/features/onboarding/presentation/view_models/onboarding_cubit.dart';
import 'package:stylish/features/onboarding/presentation/view_models/onboarding_state.dart';
import 'package:stylish/l10n/generated/app_localizations.dart';

class OnboardingPrevButton extends StatelessWidget {
  final PageController pageController;

  const OnboardingPrevButton({super.key, required this.pageController});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        return TextButton(
          onPressed: state.currentPage > 0
              ? () {
                  pageController.previousPage(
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
        );
      },
    );
  }
}
