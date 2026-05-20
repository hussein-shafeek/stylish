import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:stylish/config/local/cache_helper_secure.dart';
import 'package:stylish/config/local/cache_helper_keys.dart';
import 'package:stylish/core/errors/failures.dart';
import 'package:stylish/core/api/api_services.dart';
import 'package:stylish/core/api/end_points.dart';
import 'package:stylish/features/auth/data/models/user_model.dart';
import 'package:stylish/features/auth/data/models/login_request_body.dart';
import 'package:stylish/features/auth/data/models/register_request_body.dart';
import 'package:stylish/features/auth/data/repos/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiServices _apiServices;

  AuthRepoImpl(this._apiServices);

  @override
  Future<Either<Failure, Map<String, dynamic>>> login({
    required LoginRequestBody loginRequestBody,
  }) async {
    try {
      final response = await _apiServices.post(
        endPoint: EndPoints.login,
        data: loginRequestBody.toJson(),
      );

      final data = response.data as Map<String, dynamic>;
      final accessToken = data['access_token'] as String?;
      final refreshToken = data['refresh_token'] as String?;

      if (accessToken != null) {
        await CacheHelperSecure.setData(
          key: CacheHelperKeys.accessToken,
          value: accessToken,
        );
      }
      if (refreshToken != null) {
        await CacheHelperSecure.setData(
          key: CacheHelperKeys.refreshToken,
          value: refreshToken,
        );
      }

      return Right(data);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> getUserProfile() async {
    try {
      final response = await _apiServices.get(endPoint: EndPoints.profile);
      final user = UserModel.fromJson(response.data as Map<String, dynamic>);
      return Right(user);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> register({
    required RegisterRequestBody registerRequestBody,
  }) async {
    try {
      final response = await _apiServices.post(
        endPoint: EndPoints.users,
        data: registerRequestBody.toJson(),
      );
      return Right(response.data as Map<String, dynamic>);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
}
