import 'package:dio/dio.dart';
import 'package:resqtraining/core/constants/api_constants.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';


class DioSingleton {
  static final DioSingleton _instance = DioSingleton._internal();
  late Dio _dio;

  factory DioSingleton() {
    return _instance;
  }

  DioSingleton._internal() {
    // Initialize Dio with your preferred configurations
    _dio = Dio(BaseOptions(
      baseUrl: baseAPI,
      connectTimeout: const Duration(seconds: 30),
    ));

    _dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        request: true,
        responseBody: true,
        responseHeader: true,
        error: true,
        compact: true,
        maxWidth: 120));
  }

  Dio get dioInstance => _dio;
}
