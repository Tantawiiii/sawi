import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import 'package:sawi/core/constant/app_texts.dart';
import 'package:sawi/core/di/inject.dart';
import 'package:sawi/core/localization/localization_provider.dart';
import 'package:sawi/features/home/settings/user_settings/models/user_profile_model.dart';
import 'package:sawi/features/home/settings/user_settings/repository/user_settings_repository.dart';
import 'ui/widgets/personal_information_section_widget.dart';
import 'ui/widgets/two_factor_authentication_section_widget.dart';
import 'ui/widgets/user_action_buttons_widget.dart';

class UserSettingsScreen extends StatefulWidget {
  const UserSettingsScreen({super.key});

  @override
  State<UserSettingsScreen> createState() => _UserSettingsScreenState();
}

class _UserSettingsScreenState extends State<UserSettingsScreen> {
  final UserSettingsRepository _repository = sl<UserSettingsRepository>();

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _companyEmailController = TextEditingController();
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // 2FA Controllers
  final TextEditingController _twoFACurrentPasswordController =
      TextEditingController();
  final TextEditingController _sixDigitCodeController = TextEditingController();

  bool _showCurrentPassword = false;
  bool _showNewPassword = false;
  bool _showConfirmPassword = false;
  bool _show2FACurrentPassword = false;
  bool _is2FAEnabled = false;
  bool _isLoading = false;
  bool _isLoadingProfile = true;
  int? _userId;

  // Store original values for discard
  String _originalFirstName = '';
  String _originalLastName = '';
  String _originalEmail = '';
  bool _original2FAEnabled = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _companyEmailController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _twoFACurrentPasswordController.dispose();
    _sixDigitCodeController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    try {
      setState(() {
        _isLoadingProfile = true;
      });

      final response = await _repository.getProfile();
      final profile = response.data;

      setState(() {
        _userId = profile.id;
        _firstNameController.text = profile.firstName;
        _lastNameController.text = profile.lastName;
        _companyEmailController.text = profile.email;
        _is2FAEnabled = profile.twoFactorAuthentication;

        // Store original values
        _originalFirstName = profile.firstName;
        _originalLastName = profile.lastName;
        _originalEmail = profile.email;
        _original2FAEnabled = profile.twoFactorAuthentication;

        _isLoadingProfile = false;
      });
    } on DioException catch (e) {
      setState(() {
        _isLoadingProfile = false;
      });

      if (mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.message ??
            loc.failedToLoadProfile;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoadingProfile = false;
      });

      if (mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${loc.unexpectedErrorOccurred}: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  void _handleDiscard() {
    setState(() {
      _firstNameController.text = _originalFirstName;
      _lastNameController.text = _originalLastName;
      _companyEmailController.text = _originalEmail;
      _is2FAEnabled = _original2FAEnabled;
      _currentPasswordController.clear();
      _newPasswordController.clear();
      _confirmPasswordController.clear();
      _twoFACurrentPasswordController.clear();
      _sixDigitCodeController.clear();
    });
  }

  Future<void> _handleSave() async {
    final loc = LocalizationProvider.localizationsOf(context);
    if (_userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.userIdNotAvailable),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    // Validate password fields if any password is provided
    if (_newPasswordController.text.isNotEmpty ||
        _confirmPasswordController.text.isNotEmpty ||
        _currentPasswordController.text.isNotEmpty) {
      if (_currentPasswordController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loc.currentPasswordRequiredToChange),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
      if (_newPasswordController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loc.newPasswordRequired),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
      if (_newPasswordController.text != _confirmPasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loc.newPasswordAndConfirmationDoNotMatch),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
      if (_newPasswordController.text.length < 8) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loc.passwordMinLength),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
    }

    try {
      setState(() {
        _isLoading = true;
      });

      final request = UpdateUserProfileRequest(
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        email: _companyEmailController.text.trim(),
        password: _newPasswordController.text.isNotEmpty
            ? _newPasswordController.text
            : null,
        passwordConfirmation: _confirmPasswordController.text.isNotEmpty
            ? _confirmPasswordController.text
            : null,
      );

      final response = await _repository.updateProfile(
        userId: _userId!,
        request: request,
      );

      // Update original values
      setState(() {
        _originalFirstName = response.data.firstName;
        _originalLastName = response.data.lastName;
        _originalEmail = response.data.email;
        _currentPasswordController.clear();
        _newPasswordController.clear();
        _confirmPasswordController.clear();
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.message),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } on DioException catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        String errorMessage = loc.failedToUpdateProfile;
        if (e.response?.data != null) {
          try {
            final errorData = e.response!.data;
            if (errorData is Map<String, dynamic>) {
              if (errorData['message'] != null) {
                errorMessage = errorData['message'] as String;
              } else if (errorData['errors'] != null) {
                final errors = errorData['errors'] as Map<String, dynamic>;
                final firstError = errors.values.first;
                if (firstError is List && firstError.isNotEmpty) {
                  errorMessage = firstError.first as String;
                }
              }
            }
          } catch (_) {
            // Use default message
          }
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${loc.unexpectedErrorOccurred}: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _handleEnable2FA() async {
    final loc = LocalizationProvider.localizationsOf(context);
    if (_userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.userIdNotAvailable),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final code = _sixDigitCodeController.text.trim();
    if (code.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.pleaseEnter6DigitCode),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (code.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.codeMustBe6Digits),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    try {
      setState(() {
        _isLoading = true;
      });

      // First confirm 2FA
      await _repository.confirm2FA(request: Confirm2FARequest(code: code));

      // Then enable 2FA
      final request = UpdateUserProfileRequest(twoFactorAuthentication: true);

      final response = await _repository.updateProfile(
        userId: _userId!,
        request: request,
      );

      setState(() {
        _is2FAEnabled = response.data.twoFactorAuthentication;
        _original2FAEnabled = _is2FAEnabled;
        _twoFACurrentPasswordController.clear();
        _sixDigitCodeController.clear();
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.message),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } on DioException catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        String errorMessage = loc.failedToEnable2FA;
        if (e.response?.data != null) {
          try {
            final errorData = e.response!.data;
            if (errorData is Map<String, dynamic>) {
              if (errorData['message'] != null) {
                errorMessage = errorData['message'] as String;
              }
            }
          } catch (_) {
            // Use default message
          }
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${loc.unexpectedErrorOccurred}: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _handleDisable2FA() async {
    final loc = LocalizationProvider.localizationsOf(context);
    if (_userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.userIdNotAvailable),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    try {
      setState(() {
        _isLoading = true;
      });

      final request = UpdateUserProfileRequest(twoFactorAuthentication: false);

      final response = await _repository.updateProfile(
        userId: _userId!,
        request: request,
      );

      setState(() {
        _is2FAEnabled = response.data.twoFactorAuthentication;
        _original2FAEnabled = _is2FAEnabled;
        _twoFACurrentPasswordController.clear();
        _sixDigitCodeController.clear();
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.message),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } on DioException catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        String errorMessage = loc.failedToDisable2FA;
        if (e.response?.data != null) {
          try {
            final errorData = e.response!.data;
            if (errorData is Map<String, dynamic>) {
              if (errorData['message'] != null) {
                errorMessage = errorData['message'] as String;
              }
            }
          } catch (_) {
            // Use default message
          }
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${loc.unexpectedErrorOccurred}: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Scaffold(
      backgroundColor: context.appThemeColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.appThemeColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(loc.userSetting),
        centerTitle: true,
      ),
      body: _isLoadingProfile
          ? Center(child: CircularProgressIndicator(color: AppColors.primary))
          : SingleChildScrollView(
              padding: EdgeInsets.all(8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    loc.userSettingsSubtitle,
                    style: TextStyle(
                      color: context.appThemeColors.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  PersonalInformationSectionWidget(
                    firstNameController: _firstNameController,
                    lastNameController: _lastNameController,
                    companyEmailController: _companyEmailController,
                    currentPasswordController: _currentPasswordController,
                    newPasswordController: _newPasswordController,
                    confirmPasswordController: _confirmPasswordController,
                    showCurrentPassword: _showCurrentPassword,
                    showNewPassword: _showNewPassword,
                    showConfirmPassword: _showConfirmPassword,
                    onToggleCurrentPasswordVisibility: () {
                      setState(() {
                        _showCurrentPassword = !_showCurrentPassword;
                      });
                    },
                    onToggleNewPasswordVisibility: () {
                      setState(() {
                        _showNewPassword = !_showNewPassword;
                      });
                    },
                    onToggleConfirmPasswordVisibility: () {
                      setState(() {
                        _showConfirmPassword = !_showConfirmPassword;
                      });
                    },
                  ),
                  SizedBox(height: 24.h),
                  TwoFactorAuthenticationSectionWidget(
                    currentPasswordController: _twoFACurrentPasswordController,
                    sixDigitCodeController: _sixDigitCodeController,
                    showCurrentPassword: _show2FACurrentPassword,
                    is2FAEnabled: _is2FAEnabled,
                    onToggleCurrentPasswordVisibility: () {
                      setState(() {
                        _show2FACurrentPassword = !_show2FACurrentPassword;
                      });
                    },
                    onEnable2FA: _handleEnable2FA,
                    onDisable2FA: _handleDisable2FA,
                  ),
                  SizedBox(height: 24.h),
                  UserActionButtonsWidget(
                    onDiscard: _handleDiscard,
                    onSave: _handleSave,
                    isLoading: _isLoading,
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
    );
  }
}
