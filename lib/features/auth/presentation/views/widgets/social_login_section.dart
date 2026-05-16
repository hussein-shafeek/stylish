import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/core/widgets/social_button.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            '- OR Continue with -',
            style: AppTextStyles.semiBold12.copyWith(
              color: AppColors.mediumGray3,
            ),
          ),
        ),
        SizedBox(height: 20.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SocialButton(
              icon: SvgPicture.asset(
                'assets/icons/google.svg',
                fit: BoxFit.contain,
              ),
              onPressed: () {},
            ),
            SizedBox(width: 16.w),
            SocialButton(
              icon: SvgPicture.asset(
                'assets/icons/apple.svg',
                fit: BoxFit.contain,
              ),
              onPressed: () {},
            ),
            SizedBox(width: 16.w),
            SocialButton(
              icon: SvgPicture.asset(
                'assets/icons/facebook.svg',
                fit: BoxFit.contain,
              ),
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }
}
