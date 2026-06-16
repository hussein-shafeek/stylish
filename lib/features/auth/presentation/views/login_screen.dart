import 'package:flutter/material.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/features/auth/presentation/views/widgets/empty_app_bar.dart';
import 'package:stylish/features/auth/presentation/views/widgets/login_view_body.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const EmptyAppBar(),
      body: const SafeArea(child: LoginViewBody()),
    );
  }
}
