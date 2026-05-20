import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_validators.dart';
import 'package:stylish/core/widgets/custom_text_field.dart';
import 'package:stylish/features/auth/presentation/views/widgets/register_agreement_text.dart';
import 'package:stylish/features/auth/presentation/views/widgets/register_form_action.dart';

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
            hintText: 'Email',
            prefixIcon: const Icon(Icons.person),
            validator: AppValidators.validateEmail,
          ),
          SizedBox(height: 30.h),
          CustomTextField(
            controller: _passwordController,
            hintText: 'Password',
            obscureText: _isPasswordObscured,
            prefixIcon: const Icon(Icons.lock),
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
            validator: AppValidators.validatePassword,
          ),
          SizedBox(height: 30.h),
          CustomTextField(
            controller: _confirmPasswordController,
            hintText: 'Confirm Password',
            obscureText: _isConfirmPasswordObscured,
            prefixIcon: const Icon(Icons.lock),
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
            validator: (value) => AppValidators.validateConfirmPassword(
              value,
              _passwordController.text,
            ),
          ),
          SizedBox(height: 19.h),
          const RegisterAgreementText(),
          SizedBox(height: 38.h),
          RegisterFormAction(
            formKey: _formKey,
            emailController: _emailController,
            passwordController: _passwordController,
          ),
        ],
      ),
    );
  }
}
