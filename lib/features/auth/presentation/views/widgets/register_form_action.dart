import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/core/widgets/custom_button.dart';
import 'package:stylish/features/auth/presentation/view_models/register/register_cubit.dart';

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
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Account created successfully!'),
              backgroundColor: Colors.green,
            ),
          );
          context.goNamed('login');
        } else if (state is RegisterFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        return CustomButton(
          text: 'Create Account',
          isLoading: state is RegisterLoading,
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              context.read<RegisterCubit>().register(
                    email: _emailController.text.trim(),
                    password: _passwordController.text.trim(),
                  );
            }
          },
        );
      },
    );
  }
}
