import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'api_constants.dart';
import '../localization/localization_service.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';

class DioClient {
  DioClient({
    required StorageService storageService,
    LocalizationService? localizationService,
  }) : _storageService = storageService,
       _localizationService = localizationService {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        validateStatus: (status) {
          if (status == 401) return false;
          return status != null && status < 500;
        },
      ),
    );

    _setupInterceptors();
  }

  late final Dio _dio;
  final StorageService _storageService;
  final LocalizationService? _localizationService;
  bool _isRefreshing = false;
  final List<_PendingRequest> _pendingRequests = [];

  void _setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = _storageService.getAccessToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }


          if (_localizationService != null) {
            final lang = _localizationService.currentLanguageCode;
            options.queryParameters ??= <String, dynamic>{};
            if (!options.queryParameters.containsKey('lang')) {
              options.queryParameters['lang'] = lang;
            }
          }

          handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            print('DioClient: 401 Unauthorized detected!');

            if (error.requestOptions.path == ApiConstants.refreshToken) {
              print('DioClient: Refresh token request failed, logging out');
              final errorMessage =
                  error.response?.data?['message'] as String? ??
                  'Unauthenticated.';
              _handleUnauthorized(errorMessage);
              handler.next(error);
              return;
            }

            final refreshToken = _storageService.getRefreshToken();
            if (refreshToken != null && !_isRefreshing) {
              print('DioClient: Attempting to refresh token...');
              try {
                final newToken = await _refreshToken(refreshToken);
                if (newToken != null) {
                  print(
                    'DioClient: Token refreshed successfully, retrying request',
                  );

                  error.requestOptions.headers['Authorization'] =
                      'Bearer $newToken';

                  final opts = Options(
                    method: error.requestOptions.method,
                    headers: error.requestOptions.headers,
                  );

                  final response = await _dio.request(
                    error.requestOptions.path,
                    data: error.requestOptions.data,
                    queryParameters: error.requestOptions.queryParameters,
                    options: opts,
                    cancelToken: error.requestOptions.cancelToken,
                  );

                  handler.resolve(response);
                  return;
                } else {
                  print('DioClient: Token refresh failed');
                  final errorMessage =
                      error.response?.data?['message'] as String? ??
                      'Unauthenticated.';
                  _handleUnauthorized(errorMessage);
                }
              } catch (e) {
                print('DioClient: Error during token refresh: $e');
                final errorMessage =
                    error.response?.data?['message'] as String? ??
                    'Unauthenticated.';
                _handleUnauthorized(errorMessage);
              }
            } else if (_isRefreshing) {
              print('DioClient: Token refresh in progress, queueing request');
              _queueRequest(error.requestOptions, handler);
              return;
            } else {
              print('DioClient: No refresh token available');
              final errorMessage =
                  error.response?.data?['message'] as String? ??
                  'Unauthenticated.';
              _handleUnauthorized(errorMessage);
            }
          }
          if (error.type == DioExceptionType.unknown && error.error != null) {
            print('DioError - Underlying error: ${error.error}');
            print('DioError - Error type: ${error.error.runtimeType}');
          }
          handler.next(error);
        },
      ),
    );

    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: true,
        error: true,
        compact: true,
        maxWidth: 90,
      ),
    );
  }

  Dio get dio => _dio;

  /// GET request
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// POST request
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.unknown && e.error == null) {
        final errorMessage =
            'Network connection failed. Please check your internet connection and try again.';
        throw DioException(
          requestOptions: e.requestOptions,
          response: e.response,
          type: e.type,
          error: errorMessage,
        );
      }
      rethrow;
    } catch (e, stackTrace) {
      print('Non-DioException error in POST: $e');
      print('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// PUT request
  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// DELETE request
  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// PATCH request
  Future<Response> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.patch(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Set authentication token
  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  /// Clear authentication token
  void clearAuthToken() {
    _dio.options.headers.remove('Authorization');
  }

  /// Update base URL
  void updateBaseUrl(String baseUrl) {
    _dio.options.baseUrl = baseUrl;
  }

  /// Refresh the access token using refresh token
  Future<String?> _refreshToken(String refreshToken) async {
    if (_isRefreshing) {
      while (_isRefreshing) {
        await Future.delayed(const Duration(milliseconds: 100));
      }
      return _storageService.getAccessToken();
    }

    _isRefreshing = true;
    try {
      final refreshDio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      final response = await refreshDio.post(
        ApiConstants.refreshToken,
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data['data'] as Map<String, dynamic>?;
        if (data != null) {
          final newAccessToken = data['access_token'] as String?;
          final newRefreshToken = data['refresh_token'] as String?;

          if (newAccessToken != null) {
            await _storageService.saveAccessToken(newAccessToken);
            if (newRefreshToken != null) {
              await _storageService.saveRefreshToken(newRefreshToken);
            }
            print('DioClient: Token refreshed and saved successfully');
            _processPendingRequests(newAccessToken);
            return newAccessToken;
          }
        }
      }
      print('DioClient: Token refresh failed - invalid response');
      _rejectPendingRequests();
      return null;
    } catch (e) {
      print('DioClient: Token refresh error: $e');
      _rejectPendingRequests();
      return null;
    } finally {
      _isRefreshing = false;
    }
  }

  void _queueRequest(RequestOptions options, ErrorInterceptorHandler handler) {
    _pendingRequests.add(_PendingRequest(options, handler));
  }

  void _processPendingRequests(String newToken) {
    final pending = List<_PendingRequest>.from(_pendingRequests);
    _pendingRequests.clear();

    for (final pendingRequest in pending) {
      pendingRequest.options.headers['Authorization'] = 'Bearer $newToken';
      _dio
          .request(
            pendingRequest.options.path,
            data: pendingRequest.options.data,
            queryParameters: pendingRequest.options.queryParameters,
            options: Options(
              method: pendingRequest.options.method,
              headers: pendingRequest.options.headers,
            ),
            cancelToken: pendingRequest.options.cancelToken,
          )
          .then(
            (response) => pendingRequest.handler.resolve(response),
            onError: (error) => pendingRequest.handler.reject(error),
          );
    }
  }

  /// Reject all pending requests when token refresh fails
  void _rejectPendingRequests() {
    final pending = List<_PendingRequest>.from(_pendingRequests);
    _pendingRequests.clear();

    for (final pendingRequest in pending) {
      final error = DioException(
        requestOptions: pendingRequest.options,
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: pendingRequest.options,
          statusCode: 401,
          data: {'message': 'Token refresh failed'},
        ),
      );
      pendingRequest.handler.reject(error);
    }
  }

  /// Handle unauthorized error
  void _handleUnauthorized(String message) {
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        print('DioClient: PostFrameCallback executed, calling AuthService');
        AuthService.handleUnauthorized(message: message);
      });
    } catch (e) {
      print('DioClient: Error scheduling auth handler: $e');
      AuthService.handleUnauthorized(message: message);
    }
  }
}

class _PendingRequest {
  final RequestOptions options;
  final ErrorInterceptorHandler handler;

  _PendingRequest(this.options, this.handler);
}
