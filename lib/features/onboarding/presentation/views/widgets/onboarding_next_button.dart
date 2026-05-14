import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/features/onboarding/presentation/view_models/onboarding_cubit.dart';
import 'package:stylish/features/onboarding/presentation/view_models/onboarding_state.dart';
import 'package:stylish/l10n/generated/app_localizations.dart';

class OnboardingNextButton extends StatelessWidget {
  final VoidCallback onNextPressed;
  final int totalPages;

  const OnboardingNextButton({
    super.key,
    required this.onNextPressed,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        return TextButton(
          onPressed: onNextPressed,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              state.currentPage == totalPages - 1
                  ? AppLocalizations.of(context)!.getStarted
                  : AppLocalizations.of(context)!.next,
              key: ValueKey<int>(state.currentPage),
              style: AppTextStyles.semiBold18.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        );
      },
    );
  }
}
