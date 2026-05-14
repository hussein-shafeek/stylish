import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/features/onboarding/presentation/view_models/onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState());

  void onPageChanged(int index) {
    emit(state.copyWith(currentPage: index));
  }

  bool get isLastPage => state.currentPage == 2;
}
