import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/features/auth/presentation/view_models/forgot_password/forgot_password_cubit.dart';
import 'package:stylish/core/widgets/custom_button.dart';

class ForgotPasswordFormAction extends StatelessWidget {
  const ForgotPasswordFormAction({
    super.key,
    required GlobalKey<FormState> formKey,
    required TextEditingController emailController,
  })  : _formKey = formKey,
        _emailController = emailController;

  final GlobalKey<FormState> _formKey;
  final TextEditingController _emailController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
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
    );
  }
}
