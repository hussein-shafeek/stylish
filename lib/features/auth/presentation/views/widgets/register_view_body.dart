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
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const RegisterHeader(),
          SizedBox(height: 36.h),
          const RegisterForm(),
          SizedBox(height: 36.h),
          const SocialLoginSection(),
          SizedBox(height: 36.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'I Already Have an Account ',
                style: AppTextStyles.regular14.copyWith(
                  color: AppColors.mediumGray2,
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: Text(
                  'Login',
                  style: AppTextStyles.bold14.copyWith(
                    color: AppColors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.primary,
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
