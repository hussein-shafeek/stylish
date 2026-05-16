import 'package:flutter/material.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';

class ForgotPasswordHeader extends StatelessWidget {
  const ForgotPasswordHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Forgot\npassword?',
      style: AppTextStyles.bold36.copyWith(
        color: AppColors.onBackground,
      ),
    );
  }
}
