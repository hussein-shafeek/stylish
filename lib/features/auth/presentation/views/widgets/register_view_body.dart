import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/features/auth/presentation/views/widgets/register_form.dart';
import 'package:stylish/features/auth/presentation/views/widgets/register_header.dart';
import 'package:stylish/features/auth/presentation/views/widgets/social_login_section.dart';

class RegisterViewBody extends StatelessWidget {
  const RegisterViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 19.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const RegisterHeader(),
          SizedBox(height: 33.h),
          const RegisterForm(),
          SizedBox(height: 40.h),
          const SocialLoginSection(),
          SizedBox(height: 29.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'I Already Have an Account ',
                style: AppTextStyles.regular14.copyWith(
                  color: AppColors.mediumGray3,
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: Text(
                  'Login',
                  style: AppTextStyles.semiBold14.copyWith(
                    color: AppColors.darkPrimary,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.darkPrimary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
