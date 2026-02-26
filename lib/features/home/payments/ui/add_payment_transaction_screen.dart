import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../../../core/localization/localization_service.dart';
import '../cubit/payment_details_cubit.dart';
import '../cubit/payment_details_state.dart';
import '../models/payment_model.dart';

class AddPaymentTransactionScreen extends StatefulWidget {
  final PaymentModel payment;

  const AddPaymentTransactionScreen({
    super.key,
    required this.payment,
  });

  @override
  State<AddPaymentTransactionScreen> createState() =>
      _AddPaymentTransactionScreenState();
}

class _AddPaymentTransactionScreenState
    extends State<AddPaymentTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime? _selectedDate;
  String? _selectedPaymentMethod;
  bool _isActive = true;
  File? _referenceImageFile;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day.toString().padLeft(2, '0')}, ${date.year}';
  }

  Future<void> _pickImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );

    if (!mounted) return;

    if (result != null && result.files.single.path != null) {
      setState(() {
        _referenceImageFile = File(result.files.single.path!);
      });
    }
  }

  void _submit(AppLocalizations loc) {
    final now = DateTime.now();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedPaymentMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.pleaseSelectPaymentMethod),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.pleaseSelectPaymentDate),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (_selectedDate!.isAfter(now)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.paymentDateCannotBeInFuture),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final amount = double.parse(
      _amountController.text.replaceAll(',', ''),
    );

    final ls = di.sl<LocalizationService>();

    context.read<PaymentDetailsCubit>().createPaymentTransaction(
          paymentId: widget.payment.id,
          paymentMethod: _selectedPaymentMethod!,
          amountPaid: amount,
          paymentDate: _selectedDate!,
          isActive: _isActive,
          notes:
              _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
          referenceImage: _referenceImageFile,
          lang: ls.currentLanguageCode,
        );
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final c = context.appThemeColors;

    final paymentMethods = <String, String>{
      'cash': loc.cash,
      'bank_transfer': loc.bankTransfer,
      'sadad': loc.sadad,
      'credit_card': loc.creditCard,
      'online': loc.onlinePayment,
    };

    return Scaffold(
      backgroundColor: c.background,
      appBar: AppBar(
        backgroundColor: c.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: c.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          loc.addPaymentTransaction,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocConsumer<PaymentDetailsCubit, PaymentDetailsState>(
        listener: (context, state) {
          final loc = LocalizationProvider.localizationsOf(context);
          if (state is PaymentTransactionAdded) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(loc.transactionCreatedSuccessfully),
                backgroundColor: AppColors.success,
              ),
            );
            Navigator.of(context).pop(true);
          } else if (state is PaymentTransactionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          final isSubmitting = state is PaymentTransactionAdding;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status
                  Text(
                    loc.status,
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Container(
                    decoration: BoxDecoration(
                      color: c.surfaceVariant,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: c.border.withValues(alpha: 0.5)),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<bool>(
                        value: _isActive,
                        items: [
                          DropdownMenuItem(
                            value: true,
                            child: Text(loc.active),
                          ),
                          DropdownMenuItem(
                            value: false,
                            child: Text(loc.inactive),
                          ),
                        ],
                        onChanged: isSubmitting
                            ? null
                            : (value) {
                                if (value == null) return;
                                setState(() {
                                  _isActive = value;
                                });
                              },
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Amount
                  Text(
                    loc.transactionAmount,
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  TextFormField(
                    controller: _amountController,
                    enabled: !isSubmitting,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      hintText: loc.amountPlaceholder,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return loc.pleaseEnterTransactionAmount;
                      }
                      final parsed = double.tryParse(
                        value.replaceAll(',', ''),
                      );
                      if (parsed == null) {
                        return loc.pleaseEnterValidNumber;
                      }
                      if (parsed < 0.01) {
                        return loc.amountCannotBeZeroOrNegative;
                      }
                      if (parsed > widget.payment.amountRemaining + 0.0001) {
                        return loc.amountCannotExceedRemaining;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),

                  // Payment date
                  Text(
                    loc.transactionDate,
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  InkWell(
                    onTap: isSubmitting
                        ? null
                        : () async {
                            final now = DateTime.now();
                            final picked = await showDatePicker(
                              context: context,
                              firstDate: DateTime(now.year - 5),
                              lastDate: now,
                              initialDate: _selectedDate ?? now,
                            );
                            if (picked != null) {
                              setState(() {
                                _selectedDate = picked;
                              });
                            }
                          },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 14.h,
                      ),
                      decoration: BoxDecoration(
                        color: c.surfaceVariant,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: c.border.withValues(alpha: 0.5)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _selectedDate != null
                                ? _formatDate(_selectedDate!)
                                : loc.selectDate,
                            style: TextStyle(
                              color: _selectedDate != null
                                  ? c.textPrimary
                                  : c.textTertiary,
                              fontSize: 14.sp,
                            ),
                          ),
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 18.sp,
                            color: c.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Payment method
                  Text(
                    loc.paymentMethodLabel,
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Container(
                    decoration: BoxDecoration(
                      color: c.surfaceVariant,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: c.border.withValues(alpha: 0.5)),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedPaymentMethod,
                        hint: Text(
                          loc.paymentMethodLabel,
                          style: TextStyle(
                            color: c.textTertiary,
                            fontSize: 14.sp,
                          ),
                        ),
                        items: paymentMethods.entries
                            .map(
                              (entry) => DropdownMenuItem<String>(
                                value: entry.key,
                                child: Text(entry.value),
                              ),
                            )
                            .toList(),
                        onChanged: isSubmitting
                            ? null
                            : (value) {
                                setState(() {
                                  _selectedPaymentMethod = value;
                                });
                              },
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Reference image
                  Text(
                    loc.proofImageOptional,
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  InkWell(
                    onTap: isSubmitting ? null : _pickImage,
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 18.h,
                      ),
                      decoration: BoxDecoration(
                        color: c.surfaceVariant,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: c.border.withValues(alpha: 0.5)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.upload_outlined,
                            size: 28.sp,
                            color: c.textSecondary,
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            _referenceImageFile != null
                                ? _referenceImageFile!.path.split('/').last
                                : loc.uploadImage,
                            style: TextStyle(
                              color: _referenceImageFile != null
                                  ? c.textPrimary
                                  : c.textTertiary,
                              fontSize: 13.sp,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'JPEG, PNG, WebP (Max 5MB)',
                            style: TextStyle(
                              color: c.textTertiary,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Notes
                  Text(
                    loc.notesOptional,
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  TextFormField(
                    controller: _notesController,
                    enabled: !isSubmitting,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: loc.enterNotes,
                    ),
                    validator: (value) {
                      if (value != null && value.length > 500) {
                        return 'Max 500 characters';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 32.h),

                  SizedBox(
                    width: double.infinity,
                    child: PrimaryButton(
                      title: loc.add,
                      onPressed: isSubmitting ? null : () => _submit(loc),
                      isLoading: isSubmitting,
                      backgroundColor: AppColors.secondary,
                      foregroundColor: c.textPrimary,
                      height: 52.h,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

