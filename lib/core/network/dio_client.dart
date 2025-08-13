import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class DioClient {
  static Dio? _dio;

  static Dio get instance {
    _dio ??= _createDio();
    return _dio!;
  }

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: true,
        logPrint: (obj) {
          final timestamp = DateTime.now().toIso8601String();
          debugPrint('🌐 [DIO] [$timestamp] $obj');
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          debugPrint('🚀 [DIO] REQUEST: ${options.method} ${options.path}');
          if (options.queryParameters.isNotEmpty) {
            debugPrint('🚀 [DIO] Query: ${options.queryParameters}');
          }

          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString(AppConstants.authTokenKey);
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onResponse: (response, handler) {
          debugPrint(
            '✅ [DIO] RESPONSE: ${response.statusCode} ${response.requestOptions.method} ${response.requestOptions.path}',
          );
          handler.next(response);
        },
        onError: (error, handler) {
          debugPrint('❌ [DIO] ERROR: ${error.type}');
          debugPrint('❌ [DIO] Error Message: ${error.message}');
          debugPrint(
            '❌ [DIO] Error Status Code: ${error.response?.statusCode}',
          );
          handler.next(error);
        },
      ),
    );

    return dio;
  }

  static void clearInstance() {
    _dio = null;
  }
}
