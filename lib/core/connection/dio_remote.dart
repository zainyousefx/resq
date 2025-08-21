import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../Features/auth/models/token_model.dart';
import '../../data/services/auth_service.dart';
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

        // Define the auth paths that require a token
        final protectedAuthPaths = [
          '/api/auth/logout/',
          '/api/auth/password/change/',
          '/api/auth/audit/'
        ];

        // Should we include the token?
        final shouldAttachToken = !options.path.contains('/auth/') ||
            protectedAuthPaths.any((path) => options.path.contains(path));

        if (shouldAttachToken) {
          final accessToken = await AuthService.getAccessToken();
          if (accessToken != null) {
            options.headers['Authorization'] = 'Bearer $accessToken';
          }
        }

        handler.next(options);
      },
      onError: (DioException error, handler) async {
        // If 401 (unauthorized), attempt refresh
        if (error.response?.statusCode == 401) {
          try {
            final refreshToken = await AuthService.getRefreshToken();

            if (refreshToken != null) {
              final refreshResponse = await _dio.post(
                '/api/auth/login/',
                data: {'refresh': refreshToken},
              );

              final newAccessToken = refreshResponse.data['access'];
              final newRefreshToken = refreshResponse.data['refresh'];

              await AuthService.saveTokenData(Token(
                accessToken: newAccessToken,
                refreshToken: newRefreshToken,
              ));

              final requestOptions = error.requestOptions;
              requestOptions.headers['Authorization'] =
                  'Bearer $newAccessToken';

              final clonedRequest = await _dio.fetch(requestOptions);
              return handler.resolve(clonedRequest);
            }
          } catch (e) {
            await AuthService.clearAllData();
            // Optionally: navigate to login or show session expired dialog
          }
        }

        return handler.next(error);
      },
    ));
  }

  Dio get dioInstance => _dio;
}
