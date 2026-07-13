import 'dart:io';
import 'package:dio/dio.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';

class DioClient {
  late final Dio _dio;
  
  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.apiBaseUrl,
        connectTimeout: Duration(seconds: AppConstants.apiTimeoutSeconds),
        receiveTimeout: Duration(seconds: AppConstants.apiTimeoutSeconds),
        sendTimeout: Duration(seconds: AppConstants.apiTimeoutSeconds),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    
    _dio.interceptors.addAll([
      _LoggingInterceptor(),
      _AuthInterceptor(),
      _RetryInterceptor(),
    ]);
  }
  
  Dio get dio => _dio;
}

class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Log request details in debug mode
    if (const bool.fromEnvironment('dart.vm.product') == false) {
      print('REQUEST: ${options.method} ${options.uri}');
      print('HEADERS: ${options.headers}');
      if (options.data != null) {
        print('BODY: ${options.data}');
      }
    }
    handler.next(options);
  }
  
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (const bool.fromEnvironment('dart.vm.product') == false) {
      print('RESPONSE: ${response.statusCode} ${response.requestOptions.uri}');
      print('DATA: ${response.data}');
    }
    handler.next(response);
  }
  
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (const bool.fromEnvironment('dart.vm.product') == false) {
      print('ERROR: ${err.response?.statusCode} ${err.requestOptions.uri}');
      print('MESSAGE: ${err.message}');
    }
    handler.next(err);
  }
}

class _AuthInterceptor extends Interceptor {
  // This will be injected with token provider
  static String? Function()? _tokenProvider;
  
  static void setTokenProvider(String? Function() provider) {
    _tokenProvider = provider;
  }
  
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = _tokenProvider?.call();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}

class _RetryInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (_shouldRetry(err) && err.requestOptions.method != 'POST') {
      try {
        final response = await _retry(err.requestOptions);
        handler.resolve(response);
      } catch (e) {
        handler.next(err);
      }
    } else {
      handler.next(err);
    }
  }
  
  bool _shouldRetry(DioException err) {
    return err.type == DioExceptionType.connectionTimeout ||
           err.type == DioExceptionType.sendTimeout ||
           err.type == DioExceptionType.receiveTimeout ||
           (err.type == DioExceptionType.badResponse && 
            err.response?.statusCode != null &&
            err.response!.statusCode! >= 500);
  }
  
  Future<Response<dynamic>> _retry(RequestOptions requestOptions) async {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );
    
    return await _dio.request<dynamic>(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }
  
  late final Dio _dio = Dio();
}

extension DioExceptionExtension on DioException {
  AppException toAppException() {
    switch (type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException('Connection timeout');
      
      case DioExceptionType.badResponse:
        final statusCode = response?.statusCode ?? 0;
        final message = response?.statusMessage ?? 'Unknown error';
        
        switch (statusCode) {
          case 400:
            return ValidationException('Bad request: $message');
          case 401:
            return AuthException('Unauthorized', code: 'INVALID_CREDENTIALS');
          case 403:
            return AuthException('Forbidden', code: 'ACCESS_DENIED');
          case 404:
            return NotFoundException('Resource not found');
          case 409:
            return ConflictException('Resource conflict');
          case 429:
            return RateLimitException('Too many requests');
          case 500:
          case 502:
          case 503:
            return ServerException('Server error: $message', statusCode: statusCode);
          default:
            return ServerException('HTTP $statusCode: $message', statusCode: statusCode);
        }
      
      case DioExceptionType.cancel:
        return NetworkException('Request cancelled');
      
      case DioExceptionType.connectionError:
        return NetworkException('No internet connection');
      
      case DioExceptionType.unknown:
      default:
        return NetworkException('Network error: ${message}');
    }
  }
}