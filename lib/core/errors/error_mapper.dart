// lib/core/errors/error_mapper.dart
import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'exceptions.dart';
import 'failures.dart';

Failure mapExceptionToFailure(Exception exception) {
  log(exception.toString());
  if (exception is BadRequestException) {
    if (exception.message is List) {
      return ValidationFailure(
        message: 'Validation failed',
        {'errors': exception.message},
        statusCode: exception.statusCode,
      );
    }
    return ServerFailure(
      message: exception.message,
      statusCode: exception.statusCode,
    );
  }
  if (exception is UnauthorizedException) {
    return InvalidCredentialsFailure(message: exception.message);
  }
  if (exception is ValidationException) {
    return ValidationFailure(
      message: exception.message,
      exception.errors,
      statusCode: exception.statusCode,
    );
  }
  if (exception is ServerException) {
    return ServerFailure(
      message: exception.message,
      statusCode: exception.statusCode,
    );
  }
  if (exception is NetworkException) {
    return NetworkFailure(message: exception.message);
  }
  if (exception is SocketException || exception is TimeoutException) {
    return const NetworkFailure();
  }

  return ServerFailure(message: 'Unexpected error: ${exception.toString()}');
}
