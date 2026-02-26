import 'package:flutter/material.dart';

import '../di/inject.dart' as di;
import '../network/dio_client.dart';
import '../routing/app_routes.dart';
import '../shared/widgets/auth_error_dialog.dart';
import 'storage_service.dart';

class AuthService {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static bool _isHandlingAuthError = false;

  /// Handle 401 Unauthorized error globally
  static Future<void> handleUnauthorized({String? message}) async {
    print('AuthService: handleUnauthorized called with message: $message');

    // Prevent multiple simultaneous auth error dialogs
    if (_isHandlingAuthError) {
      print('AuthService: Already handling auth error, skipping...');
      return;
    }
    _isHandlingAuthError = true;

    try {
      // Clear auth data first
      print('AuthService: Clearing auth data...');
      await _clearAuthData();
      print('AuthService: Auth data cleared');

      // Use addPostFrameCallback to ensure we're on UI thread
      // This ensures the dialog is shown after the current frame is rendered
      WidgetsBinding.instance.addPostFrameCallback((_) {
        print('AuthService: PostFrameCallback executed, showing dialog');
        _showDialogAndNavigate();
      });
    } catch (e, stackTrace) {
      print('AuthService: Error handling unauthorized: $e');
      print('AuthService: Stack trace: $stackTrace');
      // If dialog fails, just navigate
      await _clearAuthData();
      _navigateToLogin();
      _isHandlingAuthError = false;
    }
  }

  static Future<void> _clearAuthData() async {
    final storageService = di.sl<StorageService>();
    await storageService.clearAuthData();

    final dioClient = di.sl<DioClient>();
    dioClient.clearAuthToken();
  }

  static Future<void> _showDialogAndNavigate() async {
    try {
      // Retry logic to ensure we get a valid context
      BuildContext? context;
      int retryCount = 0;
      const maxRetries = 5;
      const retryDelay = Duration(milliseconds: 200);

      while (context == null && retryCount < maxRetries) {
        context = navigatorKey.currentContext;
        if (context == null) {
          print(
            'AuthService: No context available, retry ${retryCount + 1}/$maxRetries',
          );
          await Future.delayed(retryDelay);
          retryCount++;
        }
      }

      if (context == null) {
        print(
          'AuthService: Could not get context after $maxRetries retries, navigating directly to login',
        );
        _navigateToLogin();
        _isHandlingAuthError = false;
        return;
      }

      print('AuthService: Context available, showing auth error dialog');

      // Show dialog and wait for it to be dismissed
      await AuthErrorDialog.show(context);
      print('AuthService: Dialog closed, navigating to login');

      // Small delay to ensure dialog is fully dismissed
      await Future.delayed(const Duration(milliseconds: 100));

      _navigateToLogin();
    } catch (e, stackTrace) {
      print('AuthService: Error in _showDialogAndNavigate: $e');
      print('AuthService: Stack trace: $stackTrace');
      // Even if dialog fails, try to navigate
      _navigateToLogin();
    } finally {
      _isHandlingAuthError = false;
    }
  }

  static void _navigateToLogin() {
    final context = navigatorKey.currentContext;
    if (context != null) {
      print('AuthService: Navigating to login');
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
    } else {
      print('AuthService: Cannot navigate - no context available');
    }
  }

  /// Check if currently handling auth error
  static bool get isHandlingAuthError => _isHandlingAuthError;
}
