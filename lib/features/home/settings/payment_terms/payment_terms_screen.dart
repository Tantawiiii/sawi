import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import 'package:sawi/core/di/inject.dart';
import 'package:sawi/core/localization/localization_provider.dart';
import 'models/payment_term_model.dart';
import 'repository/payment_terms_repository.dart';
import 'ui/widgets/add_payment_condition_section_widget.dart';
import 'ui/widgets/payment_terms_action_buttons_widget.dart';
import 'ui/widgets/payment_terms_list_widget.dart';
import 'ui/widgets/payment_terms_pagination_widget.dart';

class PaymentTermsScreen extends StatefulWidget {
  const PaymentTermsScreen({super.key});

  @override
  State<PaymentTermsScreen> createState() => _PaymentTermsScreenState();
}

class _PaymentTermsScreenState extends State<PaymentTermsScreen> {
  final PaymentTermsRepository _repository = sl<PaymentTermsRepository>();

  final TextEditingController _paymentConditionController =
      TextEditingController();
  final TextEditingController _numberOfDaysController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  final GlobalKey _editFormKey = GlobalKey();

  List<PaymentTerm> _paymentTerms = [];
  PaymentTermsPagination? _pagination;
  bool _isLoading = false;
  bool _isLoadingList = true;
  int _itemsPerPage = 4;
  int _currentPage = 1;
  int? _editingTermId;
  bool _isActive = true;

  @override
  void initState() {
    super.initState();
    _loadPaymentTerms();
  }

  @override
  void dispose() {
    _paymentConditionController.dispose();
    _numberOfDaysController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _loadPaymentTerms() async {
    try {
      setState(() {
        _isLoadingList = true;
      });

      final response = await _repository.getPaymentTerms(
        perPage: _itemsPerPage,
        page: _currentPage,
      );

      setState(() {
        _paymentTerms = response.data;
        _pagination = response.pagination;
        _isLoadingList = false;
      });
    } on DioException catch (e) {
      setState(() {
        _isLoadingList = false;
      });


      if (mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        final fromApi = e.response?.data?['message'];
        final fromException = (e.error?.toString() ?? e.message ?? '').trim();
        final fallback = loc.failedToLoadPaymentTerms;
        final errorMessage = (fromApi is String && fromApi.isNotEmpty)
            ? fromApi
            : (fromException.isNotEmpty ? fromException : fallback);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } catch (e, stackTrace) {
      setState(() {
        _isLoadingList = false;
      });

      debugPrint('[PaymentTerms] Error: $e');
      debugPrint('[PaymentTerms] StackTrace: $stackTrace');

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
      _paymentConditionController.clear();
      _numberOfDaysController.clear();
      _descriptionController.clear();
      _editingTermId = null;
      _isActive = true;
    });
  }

  Future<void> _handleSave() async {
    final loc = LocalizationProvider.localizationsOf(context);
    final paymentCondition = _paymentConditionController.text.trim();
    final numberOfDays = int.tryParse(_numberOfDaysController.text.trim());
    final description = _descriptionController.text.trim();

    if (paymentCondition.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.paymentConditionRequired),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (numberOfDays == null || numberOfDays < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.numberOfDaysMustBeValid),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final wasEditing = _editingTermId != null;
    try {
      setState(() {
        _isLoading = true;
      });

      if (_editingTermId != null) {
        await _repository.updatePaymentTerm(
          paymentTermId: _editingTermId!,
          request: UpdatePaymentTermRequest(
            paymentCondition: paymentCondition,
            numberOfDaysDue: numberOfDays,
            description: description,
            isActive: _isActive,
          ),
        );
      } else {
        await _repository.createPaymentTerm(
          request: CreatePaymentTermRequest(
            paymentCondition: paymentCondition,
            numberOfDaysDue: numberOfDays,
            description: description.isEmpty ? null : description,
            isActive: _isActive,
          ),
        );
      }

      await _loadPaymentTerms();

      setState(() {
        _isLoading = false;
        _paymentConditionController.clear();
        _numberOfDaysController.clear();
        _descriptionController.clear();
        _editingTermId = null;
        _isActive = true;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              wasEditing
                  ? loc.paymentTermUpdatedSuccessfully
                  : loc.paymentTermCreatedSuccessfully,
            ),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } on DioException catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        String errorMessage = loc.failedToSavePaymentTerm;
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${loc.unexpectedErrorOccurred}: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  void _handleEdit(PaymentTerm term) {
    setState(() {
      _editingTermId = term.paymentTermsId;
      _paymentConditionController.text = term.paymentCondition;
      _numberOfDaysController.text = term.numberOfDaysDue.toString();
      _descriptionController.text = term.description ?? '';
      _isActive = term.isActive;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final formContext = _editFormKey.currentContext;
      if (formContext != null) {
        Scrollable.ensureVisible(
          formContext,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment: 0.1,
        );
      }
    });
  }

  Future<void> _handleDelete(int paymentTermId) async {
    final loc = LocalizationProvider.localizationsOf(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: context.appThemeColors.surface,
        title: Text(
          loc.deletePaymentTerm,
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          loc.deletePaymentTermConfirmation,
          style: TextStyle(
            color: context.appThemeColors.textSecondary,
            fontSize: 14.sp,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              loc.cancel,
              style: TextStyle(color: context.appThemeColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(loc.delete, style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      setState(() {
        _isLoading = true;
      });

      await _repository.deletePaymentTerm(paymentTermId: paymentTermId);
      await _loadPaymentTerms();

      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        final loc2 = LocalizationProvider.localizationsOf(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loc2.paymentTermDeletedSuccessfully),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } on DioException catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        final loc2 = LocalizationProvider.localizationsOf(context);
        String errorMessage = loc2.failedToDeletePaymentTerm;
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
        final loc2 = LocalizationProvider.localizationsOf(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${loc2.unexpectedErrorOccurred}: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _handleToggleActive(PaymentTerm term) async {
    try {
      setState(() {
        _isLoading = true;
      });

      await _repository.updatePaymentTerm(
        paymentTermId: term.paymentTermsId,
        request: UpdatePaymentTermRequest(isActive: !term.isActive),
      );

      await _loadPaymentTerms();

      setState(() {
        _isLoading = false;
      });
    } on DioException catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        String errorMessage = loc.failedToUpdatePaymentTerm;
        if (e.response?.data != null) {
          try {
            final errorData = e.response!.data;
            if (errorData is Map<String, dynamic>) {
              if (errorData['message'] != null) {
                errorMessage = errorData['message'] as String;
                //  print(errorMessagex);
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

  void _handleItemsPerPageChanged(int itemsPerPage) {
    setState(() {
      _itemsPerPage = itemsPerPage;
      _currentPage = 1;
    });
    _loadPaymentTerms();
  }

  void _handlePageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
    _loadPaymentTerms();
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Scaffold(
      backgroundColor: context.appThemeColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: context.appThemeColors.textPrimary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(loc.paymentTerms),
        centerTitle: true,
      ),
      body: _isLoadingList
          ? Center(child: CircularProgressIndicator(color: AppColors.primary))
          : SingleChildScrollView(
              padding: EdgeInsets.all(8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    loc.paymentTermsSubtitle,
                    style: TextStyle(
                      color: context.appThemeColors.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  KeyedSubtree(
                    key: _editFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AddPaymentConditionSectionWidget(
                          paymentConditionController: _paymentConditionController,
                          numberOfDaysController: _numberOfDaysController,
                          descriptionController: _descriptionController,
                        ),
                        SizedBox(height: 24.h),
                        Row(
                          children: [
                            Expanded(
                              child: SwitchListTile(
                                title: Text(
                                  loc.active,
                                  style: TextStyle(
                                    color: context.appThemeColors.textPrimary,
                                    fontSize: 14.sp,
                                  ),
                                ),
                                value: _isActive,
                                onChanged: (value) {
                                  setState(() {
                                    _isActive = value;
                                  });
                                },
                                activeColor: AppColors.success,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        PaymentTermsActionButtonsWidget(
                          onDiscard: _handleDiscard,
                          onSave: _handleSave,
                          isLoading: _isLoading,
                          isEditing: _editingTermId != null,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32.h),
                  if (_pagination != null) ...[
                    Wrap(
                      spacing: 12.w,
                      runSpacing: 12.h,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          '${loc.paymentTerms} (${_pagination!.total})',
                          style: TextStyle(
                            color: context.appThemeColors.textPrimary,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        PaymentTermsPaginationWidget(
                          selectedItemsPerPage: _itemsPerPage,
                          onItemsPerPageChanged: _handleItemsPerPageChanged,
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                  ],
                  PaymentTermsListWidget(
                    paymentTerms: _paymentTerms,
                    onEdit: _handleEdit,
                    onDelete: _handleDelete,
                    onToggleActive: _handleToggleActive,
                  ),
                  if (_pagination != null && _pagination!.lastPage > 1) ...[
                    SizedBox(height: 24.h),
                    _buildPageNavigation(),
                  ],
                  SizedBox(height: 24.h),
                ],
              ),
            ),
    );
  }

  Widget _buildPageNavigation() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: Icon(
            Icons.chevron_left,
            color: context.appThemeColors.textPrimary,
          ),
          onPressed: _currentPage > 1
              ? () => _handlePageChanged(_currentPage - 1)
              : null,
        ),
        ...List.generate(_pagination!.lastPage, (index) {
          final page = index + 1;
          final isSelected = page == _currentPage;
          return GestureDetector(
            onTap: () => _handlePageChanged(page),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.secondary
                    : context.appThemeColors.surfaceVariant,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                page.toString(),
                style: TextStyle(
                  color: isSelected
                      ? context.appThemeColors.textPrimary
                      : context.appThemeColors.textSecondary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        }),
        IconButton(
          icon: Icon(
            Icons.chevron_right,
            color: context.appThemeColors.textPrimary,
          ),
          onPressed: _currentPage < _pagination!.lastPage
              ? () => _handlePageChanged(_currentPage + 1)
              : null,
        ),
      ],
    );
  }
}
