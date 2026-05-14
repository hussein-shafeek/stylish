import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/features/onboarding/presentation/view_models/onboarding_cubit.dart';
import 'package:stylish/features/onboarding/presentation/views/widgets/onboarding_view_body.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingCubit(),
      child: const Scaffold(
        backgroundColor: AppColors.surface,
        body: OnboardingViewBody(),
      ),
    );
  }
}
