import 'package:belgorod_shelter/src/auth/data/storage/token_storage.dart';
import 'package:belgorod_shelter/src/core/client/interceptor401.dart';
import 'package:belgorod_shelter/src/core/constants/api_constants.dart';
import 'package:dio/dio.dart';

class DioClient {
  DioClient() {
    dio.options = _buildOptions();
  }

  void init({
    required TokenStorage tokenStorage,
  }) {
    dio.interceptors.add(
      DioInterceptor(
        tokenStorage: tokenStorage,
        dio: dio,
      ),
    );
  }

  final dio = Dio();

  BaseOptions _buildOptions() {
    return BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      receiveTimeout: const Duration(seconds: 5),
      connectTimeout: const Duration(seconds: 5),
    );
  }
}
