import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/core/widgets/custom_button.dart';

class RegisterFormAction extends StatelessWidget {
  const RegisterFormAction({
    super.key,
    required GlobalKey<FormState> formKey,
    required TextEditingController emailController,
    required TextEditingController passwordController,
  })  : _formKey = formKey,
        _emailController = emailController,
        _passwordController = passwordController;

  final GlobalKey<FormState> _formKey;
  final TextEditingController _emailController;
  final TextEditingController _passwordController;

  @override
  Widget build(BuildContext context) {
    // TODO: Re-integrate BlocConsumer<RegisterCubit, RegisterState> when backend is ready
    return CustomButton(
      text: 'Create Account',
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          context.goNamed('get_started');
        }
      },
    );
  }
}
