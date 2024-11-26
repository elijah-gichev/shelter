import 'dart:io';

import 'package:belgorod_shelter/src/auth/data/storage/token_storage.dart';
import 'package:belgorod_shelter/src/core/client/log.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioInterceptor extends QueuedInterceptor {
  DioInterceptor({
    required this.tokenStorage,
    required this.dio,
  });

  @protected
  final TokenStorage tokenStorage;

  @protected
  final Dio dio;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = tokenStorage.getJWT();
    if (token != null) {
      options.headers.addAll({
        'Authorization': 'Bearer $token',
      });
    }
    super.onRequest(options, handler);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == HttpStatus.forbidden) {
      final url = err.response?.realUri;
      log('DioInterceptor error $url');
      await tokenStorage.clear();
    }
    super.onError(err, handler);
  }
}

extension RequestOptionToOptions on RequestOptions {
  Options toOptions({Map<String, dynamic>? headers}) => Options(
        method: method,
        sendTimeout: sendTimeout,
        receiveTimeout: receiveTimeout,
        extra: extra,
        headers: headers?.isNotEmpty == true ? (this.headers..addAll(headers!)) : this.headers,
        responseType: responseType,
        contentType: contentType,
        validateStatus: validateStatus,
        receiveDataWhenStatusError: receiveDataWhenStatusError,
        followRedirects: followRedirects,
        maxRedirects: maxRedirects,
        requestEncoder: requestEncoder,
        responseDecoder: responseDecoder,
        listFormat: listFormat,
      );
}
