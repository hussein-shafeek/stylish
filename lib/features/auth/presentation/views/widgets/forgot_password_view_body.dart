import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/features/auth/presentation/views/widgets/forgot_password_form.dart';
import 'package:stylish/features/auth/presentation/views/widgets/forgot_password_header.dart';

class ForgotPasswordViewBody extends StatelessWidget {
  const ForgotPasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 19.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ForgotPasswordHeader(),
          SizedBox(height: 32.h),
          const ForgotPasswordForm(),
        ],
      ),
    );
  }
}
