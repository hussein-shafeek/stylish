import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish/core/widgets/custom_button.dart';
import 'package:stylish/features/auth/presentation/view_models/login/login_cubit.dart';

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
          context.goNamed('get_started');
        } else if (state is LoginFailure) {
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
          text: 'Login',
          isLoading: state is LoginLoading,
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              context.read<LoginCubit>().login(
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

