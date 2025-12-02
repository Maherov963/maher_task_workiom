import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:maher_test/core/errors/exceptions.dart';

class ApiClient {
  final http.Client client;
  static const int kTimeout = 30;
  ApiClient({required this.client});

  Future<T> get<T>({
    required String url,
    required T Function(dynamic data) parseResponse,
    Map<String, String>? headers,
    Map<String, dynamic>? queryParams,
    String? token,
    Duration? timeout,
  }) async {
    final uri = Uri.parse(url).replace(
      queryParameters:
          queryParams?.map((key, value) => MapEntry(key, value.toString())),
    );
    try {
      final response = await client
          .get(
            uri,
            headers: _buildHeaders(headers, token),
          )
          .timeout(timeout ?? const Duration(seconds: kTimeout));
      return _handleResponse(response: response, onSuccess: parseResponse);
    } catch (e) {
      if (e is TimeoutException) {
        throw AppException('Request timeout', 408);
      }
      rethrow;
    }
  }

  Future<T> post<T>({
    required String url,
    dynamic body,
    required T Function(dynamic data) parseResponse,
    Map<String, String>? headers,
    String? token,
    Duration? timeout,
  }) async {
    try {
      final response = await client
          .post(
            Uri.parse(url),
            headers: _buildHeaders(headers, token),
            body: body == null ? null : jsonEncode(body),
          )
          .timeout(timeout ?? const Duration(seconds: kTimeout));

      return _handleResponse(response: response, onSuccess: parseResponse);
    } catch (e) {
      if (e is TimeoutException) {
        throw AppException('Request timeout', 408);
      }
      rethrow;
    }
  }

  Future<T> put<T>({
    required String url,
    dynamic body,
    required T Function(dynamic data) parseResponse,
    Map<String, String>? headers,
    String? token,
    Duration? timeout,
  }) async {
    try {
      final response = await client
          .put(
            Uri.parse(url),
            headers: _buildHeaders(headers, token),
            body: jsonEncode(body),
          )
          .timeout(timeout ?? const Duration(seconds: kTimeout));

      return _handleResponse(response: response, onSuccess: parseResponse);
    } catch (e) {
      if (e is TimeoutException) {
        throw AppException('Request timeout', 408);
      }
      rethrow;
    }
  }

  Future<T> patch<T>({
    required String url,
    dynamic body,
    required T Function(dynamic data) parseResponse,
    Map<String, String>? headers,
    String? token,
    Duration? timeout,
  }) async {
    try {
      log(jsonEncode(body));
      final response = await client
          .patch(
            Uri.parse(url),
            headers: _buildHeaders(headers, token),
            body: jsonEncode(body),
          )
          .timeout(timeout ?? const Duration(seconds: kTimeout));
      return _handleResponse(response: response, onSuccess: parseResponse);
    } catch (e) {
      if (e is TimeoutException) {
        throw AppException('Request timeout', 408);
      }
      rethrow;
    }
  }

  Future<T> delete<T>({
    required String url,
    dynamic body,
    required T Function(dynamic data) parseResponse,
    Map<String, String>? headers,
    String? token,
    Duration? timeout,
  }) async {
    try {
      final response = await client
          .delete(
            Uri.parse(url),
            headers: _buildHeaders(headers, token),
            body: body == null ? null : jsonEncode(body),
          )
          .timeout(timeout ?? const Duration(seconds: kTimeout));
      return _handleResponse(response: response, onSuccess: parseResponse);
    } catch (e) {
      if (e is TimeoutException) {
        throw AppException('Request timeout', 408);
      }
      rethrow;
    }
  }

  Map<String, String> _buildHeaders(
    Map<String, String>? headers,
    String? token,
  ) {
    final defaultHeaders = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    return {...defaultHeaders, ...?headers};
  }

  T _handleResponse<T>({
    required http.Response response,
    required T Function(dynamic data) onSuccess,
  }) {
    final statusCode = response.statusCode;
    final responseBody = jsonDecode(response.body);
    log(response.body);
    if (statusCode >= 200 && statusCode < 300) {
      return onSuccess(responseBody);
    }

    final String errorMessage;
    final message = responseBody['error']['message'];
    if (message is String) {
      errorMessage = message;
    } else {
      errorMessage = message["message"] ?? 'Request failed';
    }

    switch (statusCode) {
      case 400:
        if (errorMessage is List) {
          throw ValidationException(
            'Validation failed',
            errorMessage,
          );
        }
        throw BadRequestException(errorMessage);
      case 401:
        throw UnauthorizedException(errorMessage);
      case 404:
        throw NotFoundException(errorMessage);
      case 422:
        throw ValidationException(
          errorMessage,
          responseBody['error']['error'] ?? {},
        );
      case 500:
        throw ServerException(errorMessage);
      default:
        throw AppException(errorMessage, statusCode);
    }
  }
}
