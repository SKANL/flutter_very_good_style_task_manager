import 'package:dio/dio.dart';

/// Custom exception class for network-related errors
class NetworkException implements Exception {
  /// Creates a [NetworkException] with the given [message]
  NetworkException(this.message);

  /// Creates a [NetworkException] from a [DioException]
  factory NetworkException.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(
          'Connection timed out. Check your internet connection.',
        );

      case DioExceptionType.badResponse:
        return NetworkException._handleStatusCode(
          dioError.response?.statusCode,
        );

      case DioExceptionType.cancel:
        return NetworkException('Request was cancelled');

      case DioExceptionType.connectionError:
        return NetworkException(
          'No internet connection. Please connect and try again.',
        );

      case DioExceptionType.badCertificate:
        return NetworkException('Invalid SSL certificate');

      case DioExceptionType.unknown:
        return NetworkException(
          'Unexpected error occurred: ${dioError.message}',
        );
    }
  }

  factory NetworkException._handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return NetworkException('Invalid request. Please check your input.');
      case 401:
        return NetworkException('Unauthorized. Please log in again.');
      case 403:
        return NetworkException('Access forbidden.');
      case 404:
        return NetworkException('Resource not found.');
      case 500:
        return NetworkException('Server error. Please try again later.');
      case 502:
        return NetworkException('Bad gateway. Server is down.');
      case 503:
        return NetworkException('Service unavailable. Try again later.');
      default:
        return NetworkException('Error: HTTP $statusCode');
    }
  }

  /// The error message
  final String message;

  @override
  String toString() => message;
}
