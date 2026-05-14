import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/features/onboarding/presentation/view_models/onboarding_cubit.dart';
import 'package:stylish/features/onboarding/presentation/view_models/onboarding_state.dart';
import 'package:stylish/l10n/generated/app_localizations.dart';

class OnboardingTopSection extends StatelessWidget {
  final int totalPages;
  final VoidCallback onSkipPressed;

  const OnboardingTopSection({
    super.key,
    required this.totalPages,
    required this.onSkipPressed,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 17.w, vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // ── Page Indicator ───────────────────────
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '${state.currentPage + 1}',
                      style: AppTextStyles.semiBold18.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    TextSpan(
                      text: '/$totalPages',
                      style: AppTextStyles.semiBold18.copyWith(
                        color: AppColors.textGrey,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Skip Button ──────────────────────────
              AnimatedOpacity(
                opacity: state.currentPage < totalPages - 1 ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: TextButton(
                  onPressed: state.currentPage < totalPages - 1
                      ? onSkipPressed
                      : null,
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
}
