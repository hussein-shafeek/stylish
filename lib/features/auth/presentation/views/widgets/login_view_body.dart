import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/features/auth/presentation/views/widgets/login_form.dart';
import 'package:stylish/features/auth/presentation/views/widgets/login_header.dart';
import 'package:stylish/features/auth/presentation/views/widgets/social_login_section.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 19.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LoginHeader(),
          SizedBox(height: 36.h),
          const LoginForm(),
          SizedBox(height: 75.h),
          const SocialLoginSection(),
          SizedBox(height: 28.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Create An Account ',
                style: AppTextStyles.regular14.copyWith(
                  color: AppColors.mediumGray3,
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.pushNamed('sign_up');
                },
                child: Text(
                  'Sign Up',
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
