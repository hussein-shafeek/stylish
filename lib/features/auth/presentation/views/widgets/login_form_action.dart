import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/features/auth/presentation/view_models/login/login_cubit.dart';
import 'package:stylish/core/widgets/custom_button.dart';

class LoginFormAction extends StatelessWidget {
  const LoginFormAction({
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
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          // Navigate to home
          // context.goNamed('home');
        }
        if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errMessage)),
          );
        }
      },
      builder: (context, state) {
        if (state is LoginLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        return CustomButton(
          text: 'Login',
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              context.read<LoginCubit>().login(
                    email: _emailController.text,
                    password: _passwordController.text,
                  );
            }
          },
        );
      },
    );
  }
}
