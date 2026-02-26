import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../constant/app_colors.dart';

extension ToastUtils on BuildContext {
  /// Show success toast message with fallback to SnackBar
  void showSuccessToast(String message) {
    // Check if fluttertoast is available, otherwise use SnackBar directly
    try {
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.success,
        textColor: Colors.white,
        fontSize: 14.sp,
      ).catchError((error) {
        // If showToast fails (e.g., MissingPluginException), use SnackBar
        _showSnackBarFallback(message, AppColors.success);
        return false;
      });
    } on MissingPluginException {
      // Plugin not linked, use SnackBar
      _showSnackBarFallback(message, AppColors.success);
    } catch (e) {
      // Any other error, use SnackBar
      _showSnackBarFallback(message, AppColors.success);
    }
  }
  
  void _showSnackBarFallback(String message, Color backgroundColor) {
    try {
      ScaffoldMessenger.of(this).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      // If ScaffoldMessenger also fails, just print
      print('Toast message: $message');
    }
  }

  /// Show error toast message with fallback to SnackBar
  void showErrorToast(String message) {
    try {
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.error,
        textColor: Colors.white,
        fontSize: 14.sp,
      ).catchError((error) {
        _showSnackBarFallback(message, AppColors.error);
        return false;
      });
    } on MissingPluginException {
      _showSnackBarFallback(message, AppColors.error);
    } catch (e) {
      _showSnackBarFallback(message, AppColors.error);
    }
  }

  /// Show warning toast message with fallback to SnackBar
  void showWarningToast(String message) {
    try {
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.warning,
        textColor: Colors.white,
        fontSize: 14.sp,
      ).catchError((error) {
        _showSnackBarFallback(message, AppColors.warning);
        return false;
      });
    } on MissingPluginException {
      _showSnackBarFallback(message, AppColors.warning);
    } catch (e) {
      _showSnackBarFallback(message, AppColors.warning);
    }
  }

  /// Show info toast message with fallback to SnackBar
  void showInfoToast(String message) {
    try {
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.primary,
        textColor: Colors.white,
        fontSize: 14.sp,
      ).catchError((error) {
        _showSnackBarFallback(message, AppColors.primary);
        return false;
      });
    } on MissingPluginException {
      _showSnackBarFallback(message, AppColors.primary);
    } catch (e) {
      _showSnackBarFallback(message, AppColors.primary);
    }
  }
}

