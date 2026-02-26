import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:file_picker/file_picker.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/localization/localization_service.dart';
import '../../../../core/shared/widgets/app_text_field.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../cubit/edit_client_cubit.dart';
import '../models/client_details_model.dart';
import '../models/client_form_data.dart';
import '../services/client_form_data_mapper.dart';
import '../services/client_form_data_service.dart';

class EditClientScreen extends StatefulWidget {
  final ClientDetailsModel client;

  const EditClientScreen({super.key, required this.client});

  @override
  State<EditClientScreen> createState() => _EditClientScreenState();
}

class _EditClientScreenState extends State<EditClientScreen> {
  final _formKey = GlobalKey<FormState>();
  final _clientNameController = TextEditingController();
  final _companyLegalNameArController = TextEditingController();
  final _companyLegalNameEnController = TextEditingController();
  final _taxNumberController = TextEditingController();
  final _streetAddress1Controller = TextEditingController();
  final _streetAddress2Controller = TextEditingController();
  final _companyNationalAddressController = TextEditingController();
  final _websiteController = TextEditingController();
  final _primaryContactNumberController = TextEditingController();
  final _secondaryContactNumberController = TextEditingController();
  final _primaryContactEmailController = TextEditingController();
  final _secondaryContactEmailController = TextEditingController();
  final _bankIbanNumberController = TextEditingController();

  int? _selectedCityId;
  int? _selectedBankId;
  bool _isCompany = true;
  String? _clientStatus;
  List<Map<String, dynamic>> _cities = [];
  List<Map<String, dynamic>> _banks = [];
  bool _isLoadingCities = false;
  bool _isLoadingBanks = false;
  List<Map<String, dynamic>> _documents = [];

  @override
  void initState() {
    super.initState();
    _initializeForm();
    _loadCities();
    _loadBanks();
  }

  void _initializeForm() {
    _clientNameController.text = widget.client.clientName;
    _companyLegalNameArController.text =
        widget.client.companyLegalName?.companyLegalNameAr ?? '';
    _companyLegalNameEnController.text =
        widget.client.companyLegalName?.companyLegalNameEn ?? '';
    _taxNumberController.text = widget.client.taxNumber ?? '';
    _streetAddress1Controller.text = widget.client.streetAddress1 ?? '';
    _streetAddress2Controller.text = widget.client.streetAddress2 ?? '';
    _companyNationalAddressController.text =
        widget.client.companyNationalAddress ?? '';
    _websiteController.text = widget.client.website ?? '';
    _primaryContactNumberController.text =
        widget.client.contact?.primaryContactNumber ?? '';
    _secondaryContactNumberController.text =
        widget.client.contact?.secondaryContactNumber ?? '';
    _primaryContactEmailController.text =
        widget.client.contact?.primaryContactEmail ?? '';
    _secondaryContactEmailController.text =
        widget.client.contact?.secondaryContactEmail ?? '';
    _bankIbanNumberController.text =
        widget.client.banking?.bankIbanNumber ?? '';

    _selectedCityId = widget.client.cityId;
    _selectedBankId = widget.client.banking?.bankNameId;
    _isCompany = widget.client.isCompany == 1;
    _clientStatus = widget.client.clientStatus;

    
    _documents = widget.client.documents.map((doc) {
      return {
        'document_type': doc.documentType,
        'file_path': doc.filePath,
        'id': doc.id,
      };
    }).toList();
  }

  void _fillFormFromClient(ClientDetailsModel client) {
    _clientNameController.text = client.clientName;
    _companyLegalNameArController.text =
        client.companyLegalName?.companyLegalNameAr ?? '';
    _companyLegalNameEnController.text =
        client.companyLegalName?.companyLegalNameEn ?? '';
    _taxNumberController.text = client.taxNumber ?? '';
    _streetAddress1Controller.text = client.streetAddress1 ?? '';
    _streetAddress2Controller.text = client.streetAddress2 ?? '';
    _companyNationalAddressController.text =
        client.companyNationalAddress ?? '';
    _websiteController.text = client.website ?? '';
    _primaryContactNumberController.text =
        client.contact?.primaryContactNumber ?? '';
    _secondaryContactNumberController.text =
        client.contact?.secondaryContactNumber ?? '';
    _primaryContactEmailController.text =
        client.contact?.primaryContactEmail ?? '';
    _secondaryContactEmailController.text =
        client.contact?.secondaryContactEmail ?? '';
    _bankIbanNumberController.text =
        client.banking?.bankIbanNumber ?? '';

    setState(() {
      _selectedCityId = client.cityId;
      _selectedBankId = client.banking?.bankNameId;
      _isCompany = client.isCompany == 1;
      _clientStatus = client.clientStatus;
      _documents = client.documents.map((doc) {
        return {
          'document_type': doc.documentType,
          'file_path': doc.filePath,
          'id': doc.id,
        };
      }).toList();
    });
  }

  Future<void> _loadCities() async {
    setState(() => _isLoadingCities = true);
    try {
      final apiService = di.sl<ApiService>();
      final response = await apiService.get(
        ApiConstants.cities,
        queryParameters: {'lang': di.sl<LocalizationService>().currentLanguageCode},
      );

      if (response.statusCode == 200) {
        final data = response.data['data'] as List<dynamic>?;
        if (data != null) {
          setState(() {
            _cities = data
                .map(
                  (item) => {
                    'id': item['id'] is int
                        ? item['id'] as int
                        : int.tryParse(item['id'].toString()) ?? 0,
                    'name':
                        item['name_en'] as String? ??
                        item['name_ar'] as String? ??
                        '',
                  },
                )
                .toList();
          });
        }
      }
    } catch (e) {

    } finally {
      setState(() => _isLoadingCities = false);
    }
  }

  Future<void> _loadBanks() async {
    setState(() => _isLoadingBanks = true);
    try {
      final apiService = di.sl<ApiService>();
      final response = await apiService.get(
        ApiConstants.banks,
        queryParameters: {'lang': di.sl<LocalizationService>().currentLanguageCode},
      );

      if (response.statusCode == 200) {
        final data = response.data['data'] as List<dynamic>?;
        if (data != null) {
          setState(() {
            _banks = data
                .map(
                  (item) => {
                    'id': item['id'] as int,
                    'name': item['name'] as String? ?? '',
                  },
                )
                .toList();
          });
        }
      }
    } catch (e) {
      // Handle error silently or show snackbar
    } finally {
      setState(() => _isLoadingBanks = false);
    }
  }

  Future<void> _pickDocument(String documentType) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final fileSize = await file.length();

        if (fileSize > 5 * 1024 * 1024) {
          // 5MB limit
          if (mounted) {
            final loc = LocalizationProvider.localizationsOf(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(loc.fileSizeTooLarge),
                backgroundColor: AppColors.error,
              ),
            );
          }
          return;
        }

        setState(() {
          final existingIndex = _documents.indexWhere(
            (doc) => doc['document_type'] == documentType,
          );
          if (existingIndex >= 0) {
            _documents[existingIndex] = {
              'document_type': documentType,
              'file_path': result.files.single.path,
              'file': file,
            };
          } else {
            _documents.add({
              'document_type': documentType,
              'file_path': result.files.single.path,
              'file': file,
            });
          }
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${LocalizationProvider.localizationsOf(context).errorPickingFile}: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final clientFormData = _buildClientFormData();
    final hasDocumentFiles = clientFormData.documents.isNotEmpty;

    if (hasDocumentFiles) {
      try {
        final formDataService = ClientFormDataService();
        final formData = await formDataService.toFormData(clientFormData);
        if (!mounted) return;
        context.read<EditClientCubit>().updateClient(
          clientId: widget.client.id,
          data: formData,
        );
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${LocalizationProvider.localizationsOf(context).errorPreparingForm}: $e'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } else {
      final data = ClientFormDataMapper.toMap(clientFormData);
      context.read<EditClientCubit>().updateClient(
        clientId: widget.client.id,
        data: data,
      );
    }
  }


  ClientFormData _buildClientFormData() {
    final documents = _documents
        .where((doc) =>
            doc['document_type'] != null && doc['file'] != null)
        .map(
          (doc) => ClientDocumentFile(
            file: doc['file'] as File,
            documentType: doc['document_type'] as String,
            filePath: (doc['file_path'] ?? doc['file']?.path)?.toString() ?? '',
          ),
        )
        .toList();

    return ClientFormData(
      clientName: _clientNameController.text.trim(),
      companyLegalNameAr: _companyLegalNameArController.text.trim(),
      companyLegalNameEn: _companyLegalNameEnController.text.trim(),
      taxNumber: _taxNumberController.text.trim(),
      streetAddress1: _streetAddress1Controller.text.trim(),
      streetAddress2: _streetAddress2Controller.text.trim().isEmpty
          ? null
          : _streetAddress2Controller.text.trim(),
      cityId: _selectedCityId,
      website: _websiteController.text.trim().isEmpty
          ? null
          : _websiteController.text.trim(),
      companyNationalAddress:
          _companyNationalAddressController.text.trim().isEmpty
          ? null
          : _companyNationalAddressController.text.trim(),
      isCompany: _isCompany,
      clientStatus: _clientStatus,
      primaryContactNumber: _primaryContactNumberController.text.trim(),
      primaryContactEmail: _primaryContactEmailController.text.trim(),
      secondaryContactNumber:
          _secondaryContactNumberController.text.trim().isEmpty
          ? null
          : _secondaryContactNumberController.text.trim(),
      secondaryContactEmail:
          _secondaryContactEmailController.text.trim().isEmpty
          ? null
          : _secondaryContactEmailController.text.trim(),
      bankNameId: _selectedBankId,
      bankIbanNumber: _bankIbanNumberController.text.trim().isEmpty
          ? null
          : _bankIbanNumberController.text.trim(),
      documents: documents,
    );
  }

  @override
  void dispose() {
    _clientNameController.dispose();
    _companyLegalNameArController.dispose();
    _companyLegalNameEnController.dispose();
    _taxNumberController.dispose();
    _streetAddress1Controller.dispose();
    _streetAddress2Controller.dispose();
    _companyNationalAddressController.dispose();
    _websiteController.dispose();
    _primaryContactNumberController.dispose();
    _secondaryContactNumberController.dispose();
    _primaryContactEmailController.dispose();
    _secondaryContactEmailController.dispose();
    _bankIbanNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return BlocListener<EditClientCubit, EditClientState>(
      listener: (context, state) {
        if (state is EditClientLoadSuccess) {
          _fillFormFromClient(state.client);
        } else if (state is EditClientUpdateSuccess) {
          final loc = LocalizationProvider.localizationsOf(context);
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(loc.clientUpdatedSuccessfully),
              backgroundColor: AppColors.success,
            ),
          );
        } else if (state is EditClientUpdateError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: context.appThemeColors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: context.appThemeColors.textPrimary),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            loc.editClient,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<EditClientCubit, EditClientState>(
          builder: (context, state) {
            final isLoading = state is EditClientUpdating;
            if (state is EditClientLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return SingleChildScrollView(
              padding: EdgeInsets.all(2.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSection(loc.clientInformation, [
                      AppTextField(
                        controller: _clientNameController,
                        hint: '${loc.clientName} *',
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return loc.clientNameRequired;
                          }
                          if (value.length > 255) {
                            return loc.clientNameMaxLength;
                          }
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
                          if (value.length > 255) {
                            return loc.maxLength255;
                          }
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
                          if (value.length > 255) {
                            return loc.maxLength255;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _taxNumberController,
                        hint: '${loc.taxNumber} *',
                        keyboardType: TextInputType.number,
                        inputFormatters: [LengthLimitingTextInputFormatter(50)],
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return loc.taxNumberRequired;
                          }
                          if (value.length != 15) {
                            return loc.taxNumberMustBe15Digits;
                          }
                          if (!RegExp(r'^\d{15}$').hasMatch(value)) {
                            return loc.taxNumberMustContainOnlyDigits;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _streetAddress1Controller,
                        hint: '${loc.streetAddress1} *',
                        maxLines: 2,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return loc.streetAddressRequired;
                          }
                          if (value.length > 255) {
                            return loc.maxLength255;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _streetAddress2Controller,
                        hint: loc.streetAddress2,
                        maxLines: 2,
                        validator: (value) {
                          if (value != null && value.length > 255) {
                            return loc.maxLength255;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _companyNationalAddressController,
                        hint: loc.companyNationalAddress,
                        validator: (value) {
                          if (value != null && value.length > 255) {
                            return loc.maxLength255;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _websiteController,
                        hint: loc.website,
                        keyboardType: TextInputType.url,

                      ),
                      SizedBox(height: 16.h),
                      _buildDropdown<int>(
                        label: '${loc.city} *',
                        value: _selectedCityId,
                        items: _cities
                            .map(
                              (city) => DropdownMenuItem<int>(
                                value: city['id'] as int,
                                child: Text(city['name'] as String),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() => _selectedCityId = value);
                        },
                        validator: (value) {
                          if (value == null) {
                            return loc.cityRequired;
                          }
                          return null;
                        },
                        isLoading: _isLoadingCities,
                      ),
                      SizedBox(height: 16.h),
                      _buildSwitch(
                        label: loc.isCompany,
                        value: _isCompany,
                        onChanged: (value) {
                          setState(() => _isCompany = value);
                        },
                      ),
                      // SizedBox(height: 16.h),
                      // _buildDropdown<String>(
                      //   label: loc.clientStatus,
                      //   value: _clientStatus,
                      //   items: ['active', 'inactive', 'blocked']
                      //       .map(
                      //         (status) => DropdownMenuItem<String>(
                      //           value: status,
                      //           child: Text(status.toUpperCase()),
                      //         ),
                      //       )
                      //       .toList(),
                      //   onChanged: (value) {
                      //     setState(() => _clientStatus = value);
                      //   },
                      // ),
                    ]),
                    SizedBox(height: 24.h),
                    _buildSection(loc.contactInformation, [
                      AppTextField(
                        controller: _primaryContactNumberController,
                        hint: '${loc.primaryContactNumber} *',
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return loc.primaryContactNumberRequired;
                          }
                          if (value.length > 20) {
                            return loc.maxLength20;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _secondaryContactNumberController,
                        hint: loc.secondaryContactNumber,
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value != null && value.length > 20) {
                            return loc.maxLength20;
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
                          if (!RegExp(
                            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                          ).hasMatch(value)) {
                            return loc.pleaseEnterValidEmail;
                          }
                          if (value.length > 255) {
                            return loc.maxLength255;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _secondaryContactEmailController,
                        hint: loc.secondaryContactEmail,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value != null && value.isNotEmpty) {
                            if (!RegExp(
                              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                            ).hasMatch(value)) {
                              return loc.pleaseEnterValidEmail;
                            }
                            if (value.length > 255) {
                              return loc.maxLength255;
                            }
                          }
                          return null;
                        },
                      ),
                    ]),
                    SizedBox(height: 24.h),
                    _buildSection(loc.bankingInformation, [
                      _buildDropdown<int>(
                        label: loc.bank,
                        value: _selectedBankId,
                        items: _banks
                            .map(
                              (bank) => DropdownMenuItem<int>(
                                value: bank['id'] as int,
                                child: Text(bank['name'] as String),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() => _selectedBankId = value);
                        },
                        isLoading: _isLoadingBanks,
                      ),
                      SizedBox(height: 16.h),
                      AppTextField(
                        controller: _bankIbanNumberController,
                        hint: loc.ibanNumber,
                        validator: (value) {
                          if (value != null && value.length > 50) {
                            return loc.maxLength50;
                          }
                          return null;
                        },
                      ),
                    ]),
                    SizedBox(height: 24.h),
                    _buildSection(loc.documents, [
                      _buildDocumentPicker(
                        loc,
                        loc.commercialRegistrationCertificate,
                        'commercial_registration_certificate',
                      ),
                      SizedBox(height: 16.h),
                      _buildDocumentPicker(
                        loc,
                        loc.zatcaRegistration,
                        'zacta_registration',
                      ),
                    ]),
                    SizedBox(height: 32.h),
                    SizedBox(
                      width: double.infinity,
                      child: PrimaryButton(
                        title: loc.updateClient,
                        onPressed: isLoading ? null : _submitForm,
                        isLoading: isLoading,
                        backgroundColor: AppColors.secondary,
                        foregroundColor: context.appThemeColors.textPrimary,
                        height: 52.h,
                      ),
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.appThemeColors.border.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 16.h),
          ...children,
        ],
      ),
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required T? value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
    String? Function(T?)? validator,
    bool isLoading = false,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items,
      onChanged: isLoading ? null : onChanged,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: context.appThemeColors.textTertiary),
        filled: true,
        fillColor: context.appThemeColors.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: context.appThemeColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: context.appThemeColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppColors.secondary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppColors.error),
        ),
        suffixIcon: isLoading
            ? Padding(
                padding: EdgeInsets.all(12.w),
                child: SizedBox(
                  width: 16.w,
                  height: 16.h,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      context.appThemeColors.textSecondary,
                    ),
                  ),
                ),
              )
            : null,
      ),
      style: TextStyle(color: context.appThemeColors.textPrimary),
    );
  }

  Widget _buildSwitch({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(color: context.appThemeColors.textPrimary, fontSize: 14.sp),
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.secondary,
        ),
      ],
    );
  }

  Widget _buildDocumentPicker(dynamic loc, String label, String documentType) {
    final document = _documents.firstWhere(
      (doc) => doc['document_type'] == documentType,
      orElse: () => {},
    );
    final hasFile = document.isNotEmpty && document['file'] != null;
    final fileName = hasFile
        ? document['file_path'].toString().split('/').last
        : document['file_path']?.toString().split('/').last ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: context.appThemeColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: context.appThemeColors.border),
                ),
                child: Text(
                  fileName.isNotEmpty ? fileName : loc.noFileSelected,
                  style: TextStyle(
                    color: fileName.isNotEmpty
                        ? context.appThemeColors.textPrimary
                        : context.appThemeColors.textTertiary,
                    fontSize: 14.sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            PrimaryButton(
              title: hasFile ? loc.change : loc.upload,
              onPressed: () => _pickDocument(documentType),
              leadingIcon: Icons.upload_file,
              backgroundColor: AppColors.secondary,
              foregroundColor: context.appThemeColors.textPrimary,
              height: 44.h,
            ),
          ],
        ),
      ],
    );
  }
}
