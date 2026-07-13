class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;
  
  AppException(
    this.message, {
    this.code,
    this.originalError,
  });
  
  @override
  String toString() {
    return 'AppException($code): $message';
  }
}

class NetworkException extends AppException {
  NetworkException(String message, {dynamic originalError})
      : super(message, code: 'NETWORK_ERROR', originalError: originalError);
}

class CacheException extends AppException {
  CacheException(String message, {dynamic originalError})
      : super(message, code: 'CACHE_ERROR', originalError: originalError);
}

class AuthException extends AppException {
  AuthException(String message, {String? code, dynamic originalError})
      : super(message, code: code ?? 'AUTH_ERROR', originalError: originalError);
}

class ValidationException extends AppException {
  ValidationException(String message, {String? code, dynamic originalError})
      : super(message, code: code ?? 'VALIDATION_ERROR', originalError: originalError);
}

class PermissionException extends AppException {
  PermissionException(String message, {dynamic originalError})
      : super(message, code: 'PERMISSION_ERROR', originalError: originalError);
}

class StorageException extends AppException {
  StorageException(String message, {String? code, dynamic originalError})
      : super(message, code: code ?? 'STORAGE_ERROR', originalError: originalError);
}

class ServerException extends AppException {
  ServerException(String message, {int? statusCode, dynamic originalError})
      : super(
          message,
          code: statusCode?.toString() ?? 'SERVER_ERROR',
          originalError: originalError,
        );
}

class NotFoundException extends AppException {
  NotFoundException(String message, {dynamic originalError})
      : super(message, code: 'NOT_FOUND', originalError: originalError);
}

class ConflictException extends AppException {
  ConflictException(String message, {dynamic originalError})
      : super(message, code: 'CONFLICT', originalError: originalError);
}

class RateLimitException extends AppException {
  RateLimitException(String message, {dynamic originalError})
      : super(message, code: 'RATE_LIMIT_EXCEEDED', originalError: originalError);
}