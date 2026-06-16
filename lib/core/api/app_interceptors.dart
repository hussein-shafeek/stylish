import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:stylish/config/local/cache_helper_secure.dart';
import 'package:stylish/config/local/cache_helper_keys.dart';
import 'package:stylish/core/api/status_code.dart';
import 'package:stylish/core/functions/logout.dart';
import 'end_points.dart';

class AppInterceptors extends Interceptor {
  late final Dio dio;

  bool _isRefreshing = false;
  final List<_PendingRequest> _queue = [];

  AppInterceptors() {
    dio = Dio(
      BaseOptions(
        baseUrl: EndPoints.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );
  }

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await CacheHelperSecure.getData(
      key: CacheHelperKeys.accessToken,
    );

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  Future<void> _updateTokens(String access, String refresh) async {
    await CacheHelperSecure.setData(
      key: CacheHelperKeys.accessToken,
      value: access,
    );

    await CacheHelperSecure.setData(
      key: CacheHelperKeys.refreshToken,
      value: refresh,
    );
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode != StatusCode.unauthorized) {
      return handler.next(err);
    }

    final requestOptions = err.requestOptions;

    if (_isRefreshing) {
      final completer = Completer<Response>();
      _queue.add(_PendingRequest(requestOptions, completer));

      try {
        final response = await completer.future;
        return handler.resolve(response);
      } catch (_) {
        return handler.reject(err);
      }
    }

    _isRefreshing = true;

    try {
      final refreshToken = await CacheHelperSecure.getData(
        key: CacheHelperKeys.refreshToken,
      );

      if (refreshToken == null || refreshToken.isEmpty) {
        logout();
        return handler.reject(err);
      }

      final refreshDio = Dio(
        BaseOptions(
          baseUrl: EndPoints.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ),
      );

      final refreshResponse = await refreshDio.post(
        EndPoints.refreshToken,
        data: {"refreshToken": refreshToken},
      );

      final newAccess = refreshResponse.data['access_token'];
      final newRefresh = refreshResponse.data['refresh_token'];

      await _updateTokens(newAccess, newRefresh);

      if (!kReleaseMode) {
        debugPrint("Token Refreshed Successfully");
      }

      /// Retry original request
      requestOptions.headers['Authorization'] = 'Bearer $newAccess';
      final response = await dio.fetch(requestOptions);

      /// Retry queued requests
      for (final pending in _queue) {
        try {
          pending.request.headers['Authorization'] = 'Bearer $newAccess';

          final res = await dio.fetch(pending.request);
          pending.completer.complete(res);
        } catch (e) {
          pending.completer.completeError(e);
        }
      }

      _queue.clear();

      return handler.resolve(response);
    } catch (e) {
      for (final pending in _queue) {
        pending.completer.completeError(e);
      }
      _queue.clear();

      logout();
      return handler.reject(err);
    } finally {
      _isRefreshing = false;
    }
  }
}

class _PendingRequest {
  final RequestOptions request;
  final Completer<Response> completer;

  _PendingRequest(this.request, this.completer);
}
