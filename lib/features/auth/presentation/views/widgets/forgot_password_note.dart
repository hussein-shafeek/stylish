import 'package:flutter/material.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';

class ForgotPasswordNote extends StatelessWidget {
  const ForgotPasswordNote({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: '* ',
        style: AppTextStyles.regular12.copyWith(
          color: AppColors.darkPrimary,
        ),
        children: [
          TextSpan(
            text: 'We will send you a message to set or reset\nyour new password',
            style: AppTextStyles.regular12.copyWith(
              color: AppColors.hintColor,
            ),
          ),
        ],
      ),
    );
  }
}
