import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../constants/api_constants.dart';

class DioSingleton {
  static final DioSingleton _instance = DioSingleton._internal();
  final Dio _dio = Dio(BaseOptions(
    baseUrl: baseAPI,
    connectTimeout: const Duration(seconds: 40),
    receiveTimeout: const Duration(seconds: 40),
  ));

  factory DioSingleton() => _instance;

  DioSingleton._internal() {
    // Logging
    _dio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
    ));

    // Token handling
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        const storage = FlutterSecureStorage();
        final accessToken = await storage.read(key: 'access_token');
        if (accessToken != null) {
          options.headers['Authorization'] = 'Bearer $accessToken';
        }
        handler.next(options);
      },

      onError: (DioException error, handler) async {
        // If 401 (unauthorized), attempt refresh
        if (error.response?.statusCode == 401) {
          try {
            const storage = FlutterSecureStorage();
            final refreshToken = await storage.read(key: 'refresh_token');

            if (refreshToken != null) {
              final refreshResponse = await _dio.post(
                '/api/auth/login/',
                data: {'refresh': refreshToken},
              );

              final newAccessToken = refreshResponse.data['access'];
              final newRefreshToken = refreshResponse.data['refresh'];

              // Save new tokens
              await storage.write(key: 'access_token', value: newAccessToken);
              await storage.write(key: 'refresh_token', value: newRefreshToken);

              // Retry the failed request with new token
              final options = error.requestOptions;
              options.headers['Authorization'] = 'Bearer $newAccessToken';

              final clonedRequest = await _dio.fetch(options);
              return handler.resolve(clonedRequest);
            }
          } catch (e) {
            // Token refresh failed (likely expired), clear storage and force logout if needed
            await const FlutterSecureStorage().deleteAll();
            // Optionally redirect to login page or show dialog
          }
        }

        // Pass other errors along
        return handler.next(error);
      },
    ));
  }

  Dio get dioInstance => _dio;
}
