import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:stylish/features/auth/data/models/register_request_body.dart';
import 'package:stylish/features/auth/data/repos/auth_repo.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepo _authRepo;

  RegisterCubit(this._authRepo) : super(RegisterInitial());

  Future<void> register({required String email, required String password}) async {
    emit(RegisterLoading());
    
    // Extract default name from email and set a static avatar URL
    final name = email.split('@')[0];
    const avatar = 'https://picsum.photos/200';

    final result = await _authRepo.register(
      registerRequestBody: RegisterRequestBody(
        name: name,
        email: email,
        password: password,
        avatar: avatar,
      ),
    );

    result.fold(
      (failure) => emit(RegisterFailure(failure.error)),
      (data) => emit(RegisterSuccess()),
    );
  }
}
