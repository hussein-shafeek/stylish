import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/features/auth/presentation/view_models/forgot_password/forgot_password_cubit.dart';
import 'package:stylish/core/widgets/custom_button.dart';
import 'package:stylish/core/widgets/custom_text_field.dart';

class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({super.key});

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            controller: _emailController,
            hintText: 'Enter your email address',
            prefixIcon: Icon(
              Icons.email,
              color: AppColors.mediumGray2,
              size: 24.w,
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your email address';
              }
              if (!value.contains('@')) {
                return 'Please enter a valid email address';
              }
              return null;
            },
          ),
          SizedBox(height: 24.h),
          RichText(
            text: TextSpan(
              text: '* ',
              style: AppTextStyles.regular12.copyWith(
                color: AppColors.primary,
              ),
              children: [
                TextSpan(
                  text:
                      'We will send you a message to set or reset\nyour new password',
                  style: AppTextStyles.regular12.copyWith(
                    color: AppColors.mediumGray2,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 36.h),
          BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
            listener: (context, state) {
              if (state is ForgotPasswordSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Password reset link sent!')),
                );
                Navigator.of(context).pop();
              }
              if (state is ForgotPasswordFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.errMessage)),
                );
              }
            },
            builder: (context, state) {
              if (state is ForgotPasswordLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              return CustomButton(
                text: 'Submit',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.read<ForgotPasswordCubit>().forgotPassword(
                      email: _emailController.text,
                    );
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
