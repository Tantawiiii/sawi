import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constant/app_colors.dart';
import '../../../core/di/inject.dart' as di;
import '../../../core/localization/app_localizations.dart';
import '../../../core/localization/localization_provider.dart';
import '../../../core/localization/localization_service.dart';
import '../../../core/services/pick_avater.dart';
import 'cubit/register_cubit.dart';
import 'widgets/register_form_buttons.dart';
import 'widgets/register_form_header.dart';
import 'widgets/register_form_initializer.dart';
import 'widgets/register_step_content_builder.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _companyNameArabicController = TextEditingController();
  final _companyNameEnglishController = TextEditingController();
  final _telephoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordConfirmationController = TextEditingController();
  final _companyNationalAddressController = TextEditingController();
  final _yearsInOperationController = TextEditingController();
  final _companyAddressController = TextEditingController();
  final _commercialRegistrationNumberController = TextEditingController();
  final _taxIdNumberController = TextEditingController();
  final _authorizedPersonFullNameController = TextEditingController();
  final _authorizedPersonNationalIdController = TextEditingController();
  final _ibanNumberController = TextEditingController();

  int? _selectedCompanyTypeId;
  int? _selectedCityId;
  int? _selectedBusinessActivityId;
  int? _selectedCompanySizeId;
  int? _selectedRevenueRangeId;
  int? _selectedBankId;
  File? _selectedLogo;
  File? _commercialRegistrationCertificate;
  File? _zatcaCertificate;
  File? _addressProof;
  File? _authorizationLetter;
  File? _ibanCertificate;
  final bool _isLoading = false;
  int _currentStep = 0;
  bool _hasFetchedCompanyTypes = false;
  RegisterCubit? _registerCubit;

  @override
  void dispose() {
    _companyNameArabicController.dispose();
    _companyNameEnglishController.dispose();
    _telephoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _passwordConfirmationController.dispose();
    _companyNationalAddressController.dispose();
    _yearsInOperationController.dispose();
    _companyAddressController.dispose();
    _commercialRegistrationNumberController.dispose();
    _taxIdNumberController.dispose();
    _authorizedPersonFullNameController.dispose();
    _authorizedPersonNationalIdController.dispose();
    _ibanNumberController.dispose();
    super.dispose();
  }

  Future<void> _pickLogo() async {
    final file = await PickAvatarService.pickAvatar(ImageSource.gallery);
    if (file != null) {
      setState(() {
        _selectedLogo = file;
      });
    }
  }

  void _onContinue() {
    // First validate form fields
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final localizations = LocalizationProvider.localizationsOf(context);

    if (_currentStep == 1) {
      if (_commercialRegistrationCertificate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              localizations.pleaseUploadCommercialRegistrationCertificate,
            ),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
      if (_zatcaCertificate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(localizations.pleaseUploadZatcaCertificate),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
      if (_addressProof == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(localizations.pleaseUploadAddressProof),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
    }

    if (_currentStep == 2) {
      if (_authorizationLetter == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(localizations.pleaseUploadAuthorizationLetter),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
    }

    // Validate file uploads for banking step
    if (_currentStep == 3) {
      if (_ibanCertificate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(localizations.pleaseUploadIbanCertificate),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
    }
    if (_currentStep < 4) {
      setState(() {
        _currentStep++;
      });
    } else if (_currentStep == 4) {
      setState(() {
        _currentStep++;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _submitRegistration();
      });
    }
  }

  Future<void> _submitRegistration() async {
    if (!mounted) return;

    final cubit = _registerCubit;
    if (cubit == null) {
      debugPrint('RegisterCubit not available');
      return;
    }

    final documents = <DocumentFile>[];

    if (_commercialRegistrationCertificate != null) {
      documents.add(
        DocumentFile(
          file: _commercialRegistrationCertificate,
          documentType: 'commercial_registration_certificate',
        ),
      );
    }

    if (_zatcaCertificate != null) {
      documents.add(
        DocumentFile(
          file: _zatcaCertificate,
          documentType: 'zacta_registration',
        ),
      );
    }

    if (_addressProof != null) {
      documents.add(
        DocumentFile(file: _addressProof, documentType: 'proof_of_address'),
      );
    }

    if (_authorizationLetter != null) {
      documents.add(
        DocumentFile(
          file: _authorizationLetter,
          documentType: 'official_authorization_letter',
        ),
      );
    }

    if (_ibanCertificate != null) {
      documents.add(
        DocumentFile(file: _ibanCertificate, documentType: 'iban_certificate'),
      );
    }

    final fullNameParts = _authorizedPersonFullNameController.text.trim().split(
      ' ',
    );
    final firstName = fullNameParts.isNotEmpty ? fullNameParts.first : '';
    final lastName = fullNameParts.length > 1
        ? fullNameParts.sublist(1).join(' ')
        : '';

    final companyNationalAddressText = _companyNationalAddressController.text
        .trim();
    final limitedCompanyNationalAddress = companyNationalAddressText.length > 8
        ? companyNationalAddressText.substring(0, 8)
        : companyNationalAddressText;

    await cubit.register(
      nameEn: _companyNameEnglishController.text.trim(),
      nameAr: _companyNameArabicController.text.trim(),
      email: _emailController.text.trim(),
      taxIdNumber: _taxIdNumberController.text.trim(),
      commercialRegistrationNumber: _commercialRegistrationNumberController.text
          .trim(),
      password: _passwordController.text.trim(),
      passwordConfirmation: _passwordConfirmationController.text.trim(),
      yearsInOperation:
          int.tryParse(_yearsInOperationController.text.trim()) ?? 0,
      logo: _selectedLogo,
      companyNationalAddress: int.tryParse(limitedCompanyNationalAddress) ?? 0,
      streetAddress1: _companyAddressController.text.trim(),
      streetAddress2: null,
      companyTypeId: _selectedCompanyTypeId ?? 0,
      revenueRangeId: _selectedRevenueRangeId ?? 0,
      cityId: _selectedCityId ?? 0,
      bankId: _selectedBankId ?? 0,
      ibanNumber: _ibanNumberController.text.trim(),
      nationalIdNumber: _authorizedPersonNationalIdController.text.trim(),
      phoneNumber: _telephoneController.text.trim(),
      businessActivityId: _selectedBusinessActivityId ?? 0,
      companySizeId: _selectedCompanySizeId ?? 0,
      firstName: firstName,
      lastName: lastName,
      clientNameEn: _companyNameEnglishController.text.trim(),
      clientNameAr: _companyNameArabicController.text.trim(),
      documents: documents.isNotEmpty ? documents : null,
      lang: 'en',
    );
  }

  void _onBack() {
    if (_currentStep == 0) {
      Navigator.of(context).pop();
    } else if (_currentStep == 5) {
      final cubit = _registerCubit;
      if (cubit != null && cubit.state is! RegisterLoading) {
        setState(() {
          _currentStep--;
        });
      } else {
        setState(() {
          _currentStep--;
        });
      }
    } else {
      setState(() {
        _currentStep--;
      });
    }
  }

  void _onStepTap(int stepIndex) {
    if (stepIndex <= _currentStep) {
      setState(() {
        _currentStep = stepIndex;
      });
    }
  }

  Widget _buildStepContent() {
    return RegisterStepContentBuilder.buildStepContent(
      currentStep: _currentStep,
      companyNameArabicController: _companyNameArabicController,
      companyNameEnglishController: _companyNameEnglishController,
      telephoneController: _telephoneController,
      emailController: _emailController,
      passwordController: _passwordController,
      passwordConfirmationController: _passwordConfirmationController,
      companyNationalAddressController: _companyNationalAddressController,
      yearsInOperationController: _yearsInOperationController,
      companyAddressController: _companyAddressController,
      commercialRegistrationNumberController:
          _commercialRegistrationNumberController,
      taxIdNumberController: _taxIdNumberController,
      authorizedPersonFullNameController: _authorizedPersonFullNameController,
      authorizedPersonNationalIdController:
          _authorizedPersonNationalIdController,
      ibanNumberController: _ibanNumberController,
      selectedCompanyTypeId: _selectedCompanyTypeId,
      selectedCityId: _selectedCityId,
      selectedBusinessActivityId: _selectedBusinessActivityId,
      selectedCompanySizeId: _selectedCompanySizeId,
      selectedRevenueRangeId: _selectedRevenueRangeId,
      selectedBankId: _selectedBankId,
      selectedLogo: _selectedLogo,
      commercialRegistrationCertificate: _commercialRegistrationCertificate,
      zatcaCertificate: _zatcaCertificate,
      addressProof: _addressProof,
      authorizationLetter: _authorizationLetter,
      ibanCertificate: _ibanCertificate,
      onCompanyTypeChanged: (value) {
        setState(() {
          _selectedCompanyTypeId = value;
        });
      },
      onCityChanged: (value) {
        setState(() {
          _selectedCityId = value;
        });
      },
      onBusinessActivityChanged: (value) {
        setState(() {
          _selectedBusinessActivityId = value;
        });
      },
      onCompanySizeChanged: (value) {
        setState(() {
          _selectedCompanySizeId = value;
        });
      },
      onRevenueChanged: (value) {
        setState(() {
          _selectedRevenueRangeId = value;
        });
      },
      onBankChanged: (value) {
        setState(() {
          _selectedBankId = value;
        });
      },
      onPickLogo: _pickLogo,
      onRemoveLogo: () {
        setState(() {
          _selectedLogo = null;
        });
      },
      onCommercialRegistrationCertificateChanged: (file) {
        setState(() {
          _commercialRegistrationCertificate = file;
        });
      },
      onZatcaCertificateChanged: (file) {
        setState(() {
          _zatcaCertificate = file;
        });
      },
      onAddressProofChanged: (file) {
        setState(() {
          _addressProof = file;
        });
      },
      onAuthorizationLetterChanged: (file) {
        setState(() {
          _authorizationLetter = file;
        });
      },
      onIbanCertificateChanged: (file) {
        setState(() {
          _ibanCertificate = file;
        });
      },
      onBack: _onBack,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<RegisterCubit>(),
      child: Builder(
        builder: (builderContext) => BlocListener<RegisterCubit, RegisterState>(
          listener: (context, state) {
            if (state is CompanyTypesError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            } else if (state is CompanySizesError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            } else if (state is RevenueRangesError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            } else if (state is BanksError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            } else if (state is BusinessActivitiesError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          },
          child: RegisterFormInitializer(
            onInitialized: () {
              if (!_hasFetchedCompanyTypes) {
                _hasFetchedCompanyTypes = true;
              }
            },
            child: Builder(
              builder: (formContext) {
                _registerCubit ??= formContext.read<RegisterCubit>();
                return _buildRegisterForm(formContext);
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRegisterForm(BuildContext context) {
    final localizationService = di.sl<LocalizationService>();

    return ListenableBuilder(
      listenable: localizationService,
      builder: (context, _) {
        final currentLocalizations = AppLocalizations(
          localizationService.currentLanguage,
        );

        return LocalizationProvider(
          service: localizationService,
          localizations: currentLocalizations,
          child: Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  RegisterFormHeader(
                    currentStep: _currentStep,
                    onStepTap: _onStepTap,
                  ),

                  Expanded(
                    child: _currentStep == 5
                        ? _buildStepContent()
                        : SingleChildScrollView(
                            padding: EdgeInsets.symmetric(horizontal: 6.w),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SizedBox(height: 8.h),
                                  _buildStepContent(),
                                  SizedBox(height: 32.h),
                                  RegisterFormButtons(
                                    onBack: _onBack,
                                    onContinue: _onContinue,
                                    isLoading: _isLoading,
                                  ),
                                  SizedBox(height: 40.h),
                                ],
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
