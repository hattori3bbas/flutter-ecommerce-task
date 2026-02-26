import 'package:dio/dio.dart';

class ApiException implements Exception {
  final int statusCode;
  final String message;

  ApiException({required this.statusCode, required this.message});

  factory ApiException.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.cancel:
        return ApiException(
          statusCode: -1,
          message: 'Request to API server was cancelled',
        );
      case DioExceptionType.connectionTimeout:
        return ApiException(
          statusCode: -1,
          message: 'Connection timeout with API server',
        );
      case DioExceptionType.receiveTimeout:
        return ApiException(
          statusCode: -1,
          message: 'Receive timeout in connection with API server',
        );
      case DioExceptionType.sendTimeout:
        return ApiException(
          statusCode: -1,
          message: 'Send timeout in connection with API server',
        );
      case DioExceptionType.connectionError:
        return ApiException(statusCode: -1, message: 'No internet connection');
      case DioExceptionType.badCertificate:
        return ApiException(statusCode: -1, message: 'Bad certificate');
      case DioExceptionType.badResponse:
        return ApiException(
          statusCode: dioError.response?.statusCode ?? -1,
          message: _handleError(
            dioError.response?.statusCode,
            dioError.response?.data,
          ),
        );
      case DioExceptionType.unknown:
        if (dioError.error.toString().contains('SocketException')) {
          return ApiException(
            statusCode: -1,
            message: 'No internet connection',
          );
        }
        return ApiException(
          statusCode: -1,
          message: 'Unexpected error occurred',
        );
    }
  }

  static String _handleError(int? statusCode, dynamic error) {
    switch (statusCode) {
      case 400:
        return 'Bad request';
      case 401:
        return 'Unauthorized';
      case 403:
        return 'Forbidden';
      case 404:
        return 'Not found';
      case 500:
        return 'Internal server error';
      case 502:
        return 'Bad gateway';
      default:
        return 'Oops something went wrong';
    }
  }

  @override
  String toString() => message;
}
