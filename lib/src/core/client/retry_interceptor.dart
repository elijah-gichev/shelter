import 'dart:io';

import 'package:belgorod_shelter/src/core/client/interceptor401.dart';
import 'package:belgorod_shelter/src/core/client/log.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:dio/dio.dart';

const _numberOfAttempts = 2;
const _waitBeforeRetry = Duration(seconds: 2);

const _retryablePathList = [
  '/service-alert/api/event/v1/danger_status/event/danger_status',
  '/service-alert/api/event/v1/danger_status/event/active_dangers',
];

class QueuedRetryInterceptor extends QueuedInterceptor {
  QueuedRetryInterceptor({
    required this.dio,
  });

  final Dio dio;

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    try {
      if (!_hasRetry(err.requestOptions.uri) || !_isRetryableError(err)) {
        handler.next(err);

        return;
      }

      Response<dynamic>? response;
      int attempts = 0;

      while (response == null && _numberOfAttempts > attempts) {
        attempts++;
        await Future<void>.delayed(_waitBeforeRetry);
        final res = await _retryRequest(err.requestOptions);

        final value = switch (res) { SuccessResult(:final value) => value, FailedResult() => null };

        if (value != null) {
          response = value;
          break;
        }
      }

      if (response != null) {
        handler.resolve(response);
        log('Retry Interceptor -=> Success ${err.requestOptions.uri}');
      } else {
        handler.next(err);
        log('Retry Interceptor -=> Failed ${err.requestOptions.uri}');
      }
    } catch (_) {
      handler.next(err);
    }
  }

  Future<Result<Response<dynamic>>> _retryRequest(RequestOptions requestOptions) async {
    try {
      log('Retry Interceptor -=> _retryRequest');
      return SuccessResult(
        await dio.request<dynamic>(
          requestOptions.path,
          data: requestOptions.data,
          queryParameters: requestOptions.queryParameters,
          cancelToken: requestOptions.cancelToken,
          onReceiveProgress: requestOptions.onReceiveProgress,
          onSendProgress: requestOptions.onSendProgress,
          options: requestOptions.toOptions(),
        ),
      );
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  bool _isRetryableError(DioException error) {
    final statusCode = error.response?.statusCode ?? -1;
    if (statusCode == HttpStatus.tooManyRequests) {
      return true;
    } else if (statusCode >= HttpStatus.internalServerError && statusCode <= HttpStatus.networkConnectTimeoutError) {
      return true;
    } else if (error.error is SocketException) {
      return true;
    }
    return false;
  }

  bool _hasRetry(Uri uri) {
    for (final retryPath in _retryablePathList) {
      final isEquals = _hasEquals(retryPath.split('/'), uri.pathSegments);
      if (isEquals) {
        return true;
      }
    }

    return false;
  }

  /// [pathSegments] allows path parameters
  bool _hasEquals(List<String> pathSegments, List<String> otherPathSegments) {
    if (pathSegments.length != otherPathSegments.length) {
      return false;
    }

    for (int i = 0; i < pathSegments.length; i++) {
      final segment = pathSegments[i];
      final otherSegment = otherPathSegments[i];
      if (!segment.startsWith(':', 0) && segment != otherSegment) {
        return false;
      }
    }

    return true;
  }
}
