import 'package:dartz/dartz.dart';
import 'package:stylish/core/errors/failures.dart';
import 'package:stylish/features/auth/data/models/user_model.dart';
import 'package:stylish/features/auth/data/models/login_request_body.dart';
import 'package:stylish/features/auth/data/models/register_request_body.dart';

abstract class AuthRepo {
  Future<Either<Failure, Map<String, dynamic>>> login({
    required LoginRequestBody loginRequestBody,
  });

  Future<Either<Failure, UserModel>> getUserProfile();

  Future<Either<Failure, Map<String, dynamic>>> register({
    required RegisterRequestBody registerRequestBody,
  });
}
