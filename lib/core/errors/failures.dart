import 'package:dio/dio.dart';
import 'package:stylish/core/utils/app_strings.dart';

abstract class Failure {
  final String error;
  const Failure(this.error);
}

class ServerFailure extends Failure {
  ServerFailure(super.error);

  factory ServerFailure.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(AppStrings.connectionTimeoutErrorMessage);
      case DioExceptionType.sendTimeout:
        return ServerFailure(AppStrings.sendTimeoutErrorMessage);
      case DioExceptionType.receiveTimeout:
        return ServerFailure(AppStrings.receiveTimeoutErrorMessage);
      case DioExceptionType.badCertificate:
        return ServerFailure(AppStrings.badCertificateErrorMessage);
      case DioExceptionType.badResponse:
        return ServerFailure.fromDioResponse(
          dioException.response?.statusCode ?? 500,
          dioException.response?.data,
        );
      case DioExceptionType.cancel:
        return ServerFailure(AppStrings.cancelErrorMessage);
      case DioExceptionType.connectionError:
        return ServerFailure(AppStrings.connectionErrorMessage);
      case DioExceptionType.unknown:
        return ServerFailure(AppStrings.unknownErrorMessage);
    }
  }

  factory ServerFailure.fromDioResponse(int statsCode, dynamic response) {
    String extractMessage(dynamic data) {
      if (data == null) return AppStrings.unknownErrorMessage;
      if (data is Map) {
        if (data.containsKey('message')) {
          final msg = data['message'];
          if (msg is List) {
            return msg.join(', ');
          }
          return msg.toString();
        }
      }
      return data.toString();
    }

    switch (statsCode) {
      case 400:
      case 401:
      case 402:
      case 403:
      case 404:
      case 409:
      case 413:
      case 422:
        return ServerFailure(extractMessage(response));
      case 500:
        return ServerFailure(AppStrings.statusCode500ErrorMessage);
      default:
        return ServerFailure(AppStrings.unknownErrorMessage);
    }
  }
}

