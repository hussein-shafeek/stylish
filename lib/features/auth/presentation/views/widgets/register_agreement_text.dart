import 'package:flutter/material.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';

class RegisterAgreementText extends StatelessWidget {
  const RegisterAgreementText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: 'By clicking the ',
        style: AppTextStyles.regular12.copyWith(
          color: AppColors.mediumGray3,
        ),
        children: [
          TextSpan(
            text: 'Register',
            style: AppTextStyles.semiBold12.copyWith(
              color: AppColors.darkPrimary,
            ),
          ),
          TextSpan(
            text: ' button, you agree to the public offer',
            style: AppTextStyles.regular12.copyWith(
              color: AppColors.mediumGray3,
            ),
          ),
        ],
      ),
    );
  }
}
