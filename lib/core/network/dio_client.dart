import 'package:dio/dio.dart';
import 'package:v2_smart_task_manager/core/network/network_exceptions.dart';

/// HTTP client wrapper for Dio with interceptors and error handling
class DioClient {
  /// Creates a [DioClient] with the given [baseUrl]
  DioClient({required String baseUrl})
      : _dio = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 5),
            receiveTimeout: const Duration(seconds: 10),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        ) {
    _dio.interceptors.add(_createLoggingInterceptor());
  }

  final Dio _dio;

  InterceptorsWrapper _createLoggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        // Debug logging for development. These prints are intentional to aid
        // local debugging and will be removed or replaced by a logger in
        // production builds.
        // ignore: avoid_print
        print('🚀 REQUEST[${options.method}] => PATH: ${options.path}');
        // Debug printing of headers is intended for local development only.
        // ignore: avoid_print
        print('   HEADERS: ${options.headers}');
        if (options.data != null) {
          // Debug printing of request body for development only.
          // ignore: avoid_print
          print('   DATA: ${options.data}');
        }
        return handler.next(options);
      },
      onResponse: (response, handler) {
        // Debug logging for development. Response prints are used to inspect
        // API responses during development and will be replaced by a proper
        // logger in production.
        // ignore: avoid_print
        print(
          '✅ RESPONSE[${response.statusCode}] => '
          'PATH: ${response.requestOptions.path}',
        );
  // Debug printing of response body for development only.
  // ignore: avoid_print
  print('   DATA: ${response.data}');
        return handler.next(response);
      },
      onError: (DioException error, handler) {
        // Debug logging for development. Error prints help during local
        // debugging to understand failures before a structured logger is
        // available.
        // ignore: avoid_print
        print(
          '❌ ERROR[${error.response?.statusCode}] => '
          'PATH: ${error.requestOptions.path}',
        );
  // Debug printing of error message for development only.
  // ignore: avoid_print
  print('   MESSAGE: ${error.message}');
        return handler.next(error);
      },
    );
  }

  /// Performs a GET request
  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
      );
      return response;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  /// Performs a POST request
  Future<Response<dynamic>> post(
    String path, {
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await _dio.post<dynamic>(path, data: data);
      return response;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  /// Performs a PUT request
  Future<Response<dynamic>> put(
    String path, {
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await _dio.put<dynamic>(path, data: data);
      return response;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  /// Performs a DELETE request
  Future<Response<dynamic>> delete(String path) async {
    try {
      final response = await _dio.delete<dynamic>(path);
      return response;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }
}
