import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_styles.dart';
import 'package:stylish/features/auth/presentation/view_models/register/register_cubit.dart';
import 'package:stylish/core/widgets/custom_button.dart';
import 'package:stylish/core/widgets/custom_text_field.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
            hintText: 'Username or Email',
            prefixIcon: Icon(
              Icons.person,
              color: AppColors.mediumGray2,
              size: 24.w,
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter username or email';
              }
              return null;
            },
          ),
          SizedBox(height: 20.h),
          CustomTextField(
            controller: _passwordController,
            hintText: 'Password',
            obscureText: _isPasswordObscured,
            prefixIcon: Icon(
              Icons.lock,
              color: AppColors.mediumGray2,
              size: 24.w,
            ),
            suffixIcon: IconButton(
              icon: SvgPicture.asset(
                _isPasswordObscured
                    ? 'assets/icons/visibility_off.svg'
                    : 'assets/icons/visibility.svg',

                width: 24.w,
                height: 24.w,
              ),
              onPressed: () {
                setState(() {
                  _isPasswordObscured = !_isPasswordObscured;
                });
              },
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }
              if (value.length < 6) {
                return 'Password must be at least 6 characters';
              }
              return null;
            },
          ),
          SizedBox(height: 20.h),
          CustomTextField(
            controller: _confirmPasswordController,
            hintText: 'Confirm Password',
            obscureText: _isConfirmPasswordObscured,
            prefixIcon: Icon(
              Icons.lock,
              color: AppColors.mediumGray2,
              size: 24.w,
            ),
            suffixIcon: IconButton(
              icon: SvgPicture.asset(
                _isConfirmPasswordObscured
                    ? 'assets/icons/visibility_off.svg'
                    : 'assets/icons/visibility.svg',
                width: 24.w,
                height: 24.w,
              ),
              onPressed: () {
                setState(() {
                  _isConfirmPasswordObscured = !_isConfirmPasswordObscured;
                });
              },
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please confirm your password';
              }
              if (value != _passwordController.text) {
                return 'Passwords do not match';
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          RichText(
            text: TextSpan(
              text: 'By clicking the ',
              style: AppTextStyles.regular12.copyWith(
                color: AppColors.mediumGray2,
              ),
              children: [
                TextSpan(
                  text: 'Register',
                  style: AppTextStyles.regular12.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                TextSpan(
                  text: ' button, you agree to the public offer',
                  style: AppTextStyles.regular12.copyWith(
                    color: AppColors.mediumGray2,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 36.h),
          BlocConsumer<RegisterCubit, RegisterState>(
            listener: (context, state) {
              if (state is RegisterSuccess) {
                // Navigate to home or login
              }
              if (state is RegisterFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.errMessage)));
              }
            },
            builder: (context, state) {
              if (state is RegisterLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              return CustomButton(
                text: 'Create Account',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.read<RegisterCubit>().register(
                      email: _emailController.text,
                      password: _passwordController.text,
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
