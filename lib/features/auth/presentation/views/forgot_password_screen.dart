import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/features/auth/presentation/views/widgets/forgot_password_view_body.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      //   leading: IconButton(
      //     padding: EdgeInsets.symmetric(horizontal: 5.w),
      //     icon: Icon(
      //       Icons.arrow_back_ios,
      //       color: AppColors.onBackground,
      //       size: 20.w,
      //     ),
      //     onPressed: () => Navigator.of(context).pop(),
      //   ),
      // ),
      body: const SafeArea(child: ForgotPasswordViewBody()),
    );
  }
}
