import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:stylish/features/auth/data/models/login_request_body.dart';
import 'package:stylish/features/auth/data/repos/auth_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepo _authRepo;

  LoginCubit(this._authRepo) : super(LoginInitial());

  Future<void> login({required String email, required String password}) async {
    emit(LoginLoading());
    final result = await _authRepo.login(
      loginRequestBody: LoginRequestBody(email: email, password: password),
    );
    result.fold(
      (failure) => emit(LoginFailure(failure.error)),
      (data) => emit(LoginSuccess()),
    );
  }
}
