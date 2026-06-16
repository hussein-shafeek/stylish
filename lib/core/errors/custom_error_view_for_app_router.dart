import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/config/routes/routes.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_strings.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/core/widgets/custom_button.dart';

class CustomErrorViewForAppRouter extends StatelessWidget {
  final String? path;

  const CustomErrorViewForAppRouter({super.key, this.path});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.0.r),
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '!oops',
                      style: AppTextStyles.bold36.copyWith(
                        fontSize: 72.sp,
                        color: const Color(0xff263238),
                      ),
                    ),
                    SizedBox(height: 50.h),
                    Image.asset(AppAssets.errorView, width: 300.w),
                    SizedBox(height: 30.h),
                    Text(
                      AppStrings.pageNotFound,
                      style: AppTextStyles.extraBold24,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      AppStrings.pageNotFoundDescription,
                      style: AppTextStyles.regular16.copyWith(
                        color: AppColors.hintColor,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 40.h),
                    SizedBox(
                      width: 300.w,
                      child: CustomButton(
                        text: AppStrings.goBack,
                        onPressed: () => context.go(Routes.onboardingView),
                      ),
                    ),
                    SizedBox(height: 50.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

