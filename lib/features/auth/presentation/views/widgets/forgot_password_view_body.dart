import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/features/auth/presentation/views/widgets/forgot_password_form.dart';
import 'package:stylish/features/auth/presentation/views/widgets/forgot_password_header.dart';

class ForgotPasswordViewBody extends StatelessWidget {
  const ForgotPasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ForgotPasswordHeader(),
          SizedBox(height: 36.h),
          const ForgotPasswordForm(),
        ],
      ),
    );
  }
}
