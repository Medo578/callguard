import 'package:callguard/core/shared/exceptions/app_exception.dart';

abstract class Failure {
  final String message;
  final String code;
  
  Failure(this.message, this.code);
  
  @override
  String toString() {
    return 'Failure($code): $message';
  }
}

class ServerFailure extends Failure {
  ServerFailure(String message, {int? statusCode})
      : super(message, statusCode?.toString() ?? 'SERVER_ERROR');
}

class NetworkFailure extends Failure {
  NetworkFailure(String message)
      : super(message, 'NETWORK_ERROR');
}

class CacheFailure extends Failure {
  CacheFailure(String message)
      : super(message, 'CACHE_ERROR');
}

class AuthFailure extends Failure {
  AuthFailure(String message, {String? code})
      : super(message, code ?? 'AUTH_ERROR');
}

class ValidationFailure extends Failure {
  ValidationFailure(String message, {String? code})
      : super(message, code ?? 'VALIDATION_ERROR');
}

class PermissionFailure extends Failure {
  PermissionFailure(String message)
      : super(message, 'PERMISSION_ERROR');
}

class NotFoundFailure extends Failure {
  NotFoundFailure(String message)
      : super(message, 'NOT_FOUND');
}

class ConflictFailure extends Failure {
  ConflictFailure(String message)
      : super(message, 'CONFLICT');
}

class RateLimitFailure extends Failure {
  RateLimitFailure(String message)
      : super(message, 'RATE_LIMIT_EXCEEDED');
}

class StorageFailure extends Failure {
  StorageFailure(String message, {String? code})
      : super(message, code ?? 'STORAGE_ERROR');
}