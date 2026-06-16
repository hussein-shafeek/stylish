import 'package:flutter/material.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';

class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Create an\naccount',
      style: AppTextStyles.bold36.copyWith(
        color: AppColors.onBackground,
      ),
    );
  }
}
