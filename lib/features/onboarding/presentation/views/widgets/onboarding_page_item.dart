import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/features/onboarding/data/models/onboarding_model.dart';

class OnboardingPageItem extends StatelessWidget {
  final OnboardingModel model;

  const OnboardingPageItem({super.key, required this.model});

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
              child: Image.asset(model.image, fit: BoxFit.contain),
            ),
          ),
          SizedBox(height: 15.h),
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
                SizedBox(height: 10.h),
                // ── Description ──────────────────────────────
                Text(
                  model.description,
                  style: AppTextStyles.semiBold14.copyWith(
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
