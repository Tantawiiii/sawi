import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/localization/localization_service.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../core/shared/widgets/app_text_field.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../cubit/clients_cubit.dart';

class QuickAddClientScreen extends StatefulWidget {
  const QuickAddClientScreen({super.key});

  @override
  State<QuickAddClientScreen> createState() => _QuickAddClientScreenState();
}

class _QuickAddClientScreenState extends State<QuickAddClientScreen> {
  final _formKey = GlobalKey<FormState>();
  final _clientNameController = TextEditingController();
  final _companyLegalNameArController = TextEditingController();
  final _companyLegalNameEnController = TextEditingController();
  final _taxNumberController = TextEditingController();
  final _streetAddress1Controller = TextEditingController();
  final _companyNationalAddressController = TextEditingController();
  final _primaryContactNumberController = TextEditingController();
  final _primaryContactEmailController = TextEditingController();

  int? _selectedCityId;
  List<Map<String, dynamic>> _cities = [];
  bool _isLoadingCities = false;

  @override
  void initState() {
    super.initState();
    _loadCities();
  }

  Future<void> _loadCities() async {
    setState(() => _isLoadingCities = true);
    try {
      final apiService = di.sl<ApiService>();
      final response = await apiService.get(
        ApiConstants.cities,
        queryParameters: {
          'lang': di.sl<LocalizationService>().currentLanguageCode,
        },
      );

      if (response.statusCode == 200 && mounted) {
        final data = response.data['data'] as List<dynamic>?;
        if (data != null) {
          setState(() {
            _cities = data
                .map(
                  (item) => {
                    'id': item['id'] is int
                        ? item['id'] as int
                        : int.tryParse(item['id'].toString()) ?? 0,
                    'name': item['name_en'] as String? ??
                        item['name_ar'] as String? ??
                        '',
                  },
                )
                .toList();
            _isLoadingCities = false;
          });
        } else {
          setState(() => _isLoadingCities = false);
        }
      } else {
        setState(() => _isLoadingCities = false);
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingCities = false);
    }
  }

  Map<String, dynamic> _buildPayload() {
    final user = di.sl<StorageService>().getUser();
    if (user == null) {
      throw Exception('User not found');
    }
    return {
      'company_id': user.companyId,
      'client_name': _clientNameController.text.trim(),
      'company_legal_name_ar': _companyLegalNameArController.text.trim(),
      'company_legal_name_en': _companyLegalNameEnController.text.trim(),
      'tax_number': _taxNumberController.text.trim(),
      'street_address_1': _streetAddress1Controller.text.trim(),
      'company_national_address':
          _companyNationalAddressController.text.trim(),
      'city_id': _selectedCityId,
      'contact': {
        'primary_contact_number': _primaryContactNumberController.text.trim(),
        'primary_contact_email': _primaryContactEmailController.text.trim(),
      },
    };
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;
    final user = di.sl<StorageService>().getUser();
    if (user == null) {
      final loc = LocalizationProvider.localizationsOf(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.sessionExpiredMessage),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    try {
      final lang = di.sl<LocalizationService>().currentLanguageCode;
      final data = _buildPayload();
      context.read<ClientsCubit>().createClient(lang: lang, data: data);
    } catch (e) {
      if (mounted) {
        final loc = LocalizationProvider.localizationsOf(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${loc.errorPreparingForm}: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _clientNameController.dispose();
    _companyLegalNameArController.dispose();
    _companyLegalNameEnController.dispose();
    _taxNumberController.dispose();
    _streetAddress1Controller.dispose();
    _companyNationalAddressController.dispose();
    _primaryContactNumberController.dispose();
    _primaryContactEmailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final c = context.appThemeColors;

    return BlocProvider.value(
      value: context.read<ClientsCubit>(),
      child: BlocListener<ClientsCubit, ClientsState>(
        listener: (context, state) {
          if (state is ClientsCreateSuccess) {
            final loc = LocalizationProvider.localizationsOf(context);
            Navigator.of(context).pop(true);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(loc.clientCreatedSuccessfully),
                backgroundColor: AppColors.success,
              ),
            );
          } else if (state is ClientsCreateError) {
            final loc = LocalizationProvider.localizationsOf(context);
            final msg = state.message.toLowerCase();
            final isTaxUniqueError =
                msg.contains('tax') && msg.contains('unique');
            final displayMessage =
                isTaxUniqueError ? loc.taxNumberMustBeUnique : state.message;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(displayMessage),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        child: Scaffold(
          backgroundColor: context.appThemeColors.background,
          appBar: AppBar(
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: context.appThemeColors.textPrimary,
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Text(
              loc.quickAddClient,
              style: TextStyle(
                color: context.appThemeColors.textPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            centerTitle: true,
          ),
          body: BlocBuilder<ClientsCubit, ClientsState>(
            builder: (context, state) {
              final isLoading = state is ClientsCreating;
              return SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppTextField(
                        controller: _clientNameController,
                        hint: '${loc.clientName} *',
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return loc.clientNameRequired;
                          }
                          if (value.length > 255) return loc.clientNameMaxLength;
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _companyLegalNameArController,
                        hint: '${loc.companyLegalNameAr} *',
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return loc.companyLegalNameArRequired;
                          }
                          if (value.length > 255) return loc.maxLength255;
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _companyLegalNameEnController,
                        hint: '${loc.companyLegalNameEn} *',
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return loc.companyLegalNameEnRequired;
                          }
                          if (value.length > 255) return loc.maxLength255;
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _taxNumberController,
                        hint: '${loc.taxNumber} * (15)',
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(15),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return loc.taxNumberRequired;
                          }
                          if (value.trim().length != 15) {
                            return loc.taxNumberMustBe15Digits;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _streetAddress1Controller,
                        hint: loc.streetAddress1,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return loc.streetAddressRequired;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _companyNationalAddressController,
                        hint: loc.companyNationalAddress,
                      ),
                      SizedBox(height: 16.h),
                      if (_isLoadingCities)
                        Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 16.h),
                            child: SizedBox(
                              width: 24.w,
                              height: 24.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        )
                      else if (_cities.isNotEmpty)
                        DropdownButtonFormField<int>(
                          value: _selectedCityId,
                          decoration: InputDecoration(
                            labelText: loc.city,
                            labelStyle: TextStyle(
                              color: c.textSecondary,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide(color: c.border),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide(color: c.border),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide(
                                color: AppColors.primary,
                                width: 1.5,
                              ),
                            ),
                            filled: true,
                            fillColor: c.surface,
                          ),
                          dropdownColor: c.surface,
                          style: TextStyle(
                            color: c.textPrimary,
                            fontSize: 14.sp,
                          ),
                          items: _cities
                              .map(
                                (city) => DropdownMenuItem<int>(
                                  value: city['id'] as int,
                                  child: Text(
                                    city['name'] as String,
                                    style: TextStyle(color: c.textPrimary),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            setState(() => _selectedCityId = value);
                          },
                          validator: (value) {
                            if (value == null) {
                              return loc.pleaseSelectCity;
                            }
                            return null;
                          },
                        ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _primaryContactNumberController,
                        hint: '${loc.primaryContactNumber} *',
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return loc.primaryContactNumberRequired;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _primaryContactEmailController,
                        hint: '${loc.primaryContactEmail} *',
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return loc.primaryContactEmailRequired;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 32.h),
                      PrimaryButton(
                        title: loc.createClient,
                        onPressed: isLoading ? null : _submitForm,
                        height: 48.h,
                        isLoading: isLoading,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
