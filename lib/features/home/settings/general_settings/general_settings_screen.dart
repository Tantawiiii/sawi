import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import 'package:sawi/core/constant/app_colors.dart';
import 'package:sawi/core/constant/app_texts.dart';
import 'package:sawi/core/di/inject.dart' as di;
import 'package:sawi/core/localization/localization_provider.dart';
import 'package:sawi/core/localization/localization_service.dart';
import 'package:sawi/core/network/api_constants.dart';
import 'package:sawi/core/services/pick_avater.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import 'package:sawi/features/home/company_profile/repository/company_profile_repository.dart';
import 'package:sawi/features/home/settings/general_settings/cubit/general_settings_cubit.dart';
import 'ui/widgets/action_buttons_widget.dart';
import 'ui/widgets/basic_information_section_widget.dart';
import 'ui/widgets/company_address_section_widget.dart';
import 'ui/widgets/company_logo_section_widget.dart';

class GeneralSettingsScreen extends StatefulWidget {
  const GeneralSettingsScreen({super.key});

  @override
  State<GeneralSettingsScreen> createState() => _GeneralSettingsScreenState();
}

class _GeneralSettingsScreenState extends State<GeneralSettingsScreen> {
  File? _selectedLogo;
  int? _selectedCityId;
  bool _formPopulated = false;

  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _telephoneController = TextEditingController();
  final TextEditingController _taxNumberController = TextEditingController();
  final TextEditingController _streetAddress1Controller =
      TextEditingController();
  final TextEditingController _streetAddress2Controller =
      TextEditingController();

  @override
  void dispose() {
    _companyNameController.dispose();
    _telephoneController.dispose();
    _taxNumberController.dispose();
    _streetAddress1Controller.dispose();
    _streetAddress2Controller.dispose();
    super.dispose();
  }

  void _populateForm(
    dynamic profile,
    String localeLanguageCode,
  ) {
    if (_formPopulated) return;
    _formPopulated = true;
    final isAr = localeLanguageCode == 'ar';
    _companyNameController.text =
        isAr ? profile.nameAr : profile.nameEn;
    if (_companyNameController.text.isEmpty) {
      _companyNameController.text = profile.nameEn.isNotEmpty
          ? profile.nameEn
          : profile.nameAr;
    }
    _telephoneController.text = profile.phoneNumber ?? '';
    _taxNumberController.text = profile.taxIdNumber ?? '';
    final addr = profile.address;
    if (addr != null) {
      _streetAddress1Controller.text = addr.streetAddress1 ?? '';
      _streetAddress2Controller.text = addr.streetAddress2 ?? '';
      _selectedCityId = addr.city?.id;
    }
  }

  Future<void> _pickLogo() async {
    final file = await PickAvatarService.pickAvatar(ImageSource.gallery);
    if (file != null) {
      setState(() {
        _selectedLogo = file;
      });
    }
  }

  String? _logoFullUrl(String? logoUrl) {
    if (logoUrl == null || logoUrl.isEmpty) return null;
    if (logoUrl.startsWith('http')) return logoUrl;
    final base = ApiConstants.storageBaseUrl;
    return base.endsWith('/') ? base + logoUrl : '$base/$logoUrl';
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    final langFromStorage = di.sl<LocalizationService>().currentLanguageCode;
    return BlocProvider(
      create: (_) {
        final cubit = GeneralSettingsCubit(
          companyProfileRepository: di.sl<CompanyProfileRepository>(),
          currentLang: langFromStorage,
        );
        cubit.load();
        return cubit;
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
            loc.generalSetting,
            style: TextStyle(fontSize: 18.sp),
          ),
          centerTitle: true,
        ),
        body: BlocConsumer<GeneralSettingsCubit, GeneralSettingsState>(
          listener: (context, state) {
            if (state is GeneralSettingsError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );
            }
            if (state is GeneralSettingsUpdateSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(loc.companyProfileUpdatedSuccessfully),
                ),
              );
              setState(() {
                _selectedLogo = null;
              });
            }
          },
          builder: (context, state) {
            if (state is GeneralSettingsLoading) {
              return Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              );
            }
            if (state is GeneralSettingsLoaded) {
              _populateForm(state.profile, langFromStorage);
              return SingleChildScrollView(
                padding: EdgeInsets.all(8.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.manageYourCompanyInfo,
                      style: TextStyle(
                        color: context.appThemeColors.textSecondary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    CompanyLogoSectionWidget(
                      selectedLogo: _selectedLogo,
                      logoNetworkUrl: _logoFullUrl(state.profile.logoUrl),
                      onPickLogo: _pickLogo,
                      onRemoveLogo: () {
                        setState(() {
                          _selectedLogo = null;
                        });
                      },
                    ),
                    SizedBox(height: 24.h),
                    BasicInformationSectionWidget(
                      companyNameController: _companyNameController,
                      telephoneController: _telephoneController,
                      taxNumberController: _taxNumberController,
                    ),
                    SizedBox(height: 24.h),
                    CompanyAddressSectionWidget(
                      streetAddress1Controller: _streetAddress1Controller,
                      streetAddress2Controller: _streetAddress2Controller,
                      cities: state.cities,
                      selectedCityId: _selectedCityId,
                      onCityChanged: (value) {
                        setState(() {
                          _selectedCityId = value;
                        });
                      },
                      isLoadingCities: false,
                    ),
                    SizedBox(height: 24.h),
                    ActionButtonsWidget(
                      onDiscard: () {
                        final addr = state.profile.address;
                        _streetAddress1Controller.text =
                            addr?.streetAddress1 ?? '';
                        _streetAddress2Controller.text =
                            addr?.streetAddress2 ?? '';
                        _selectedCityId = addr?.city?.id;
                        setState(() {});
                      },
                      onSave: () {
                        context.read<GeneralSettingsCubit>().updateProfile(
                              nationalAddress: state.profile.address
                                  ?.nationalAddress,
                              streetAddress1:
                                  _streetAddress1Controller.text.trim(),
                              streetAddress2:
                                  _streetAddress2Controller.text.trim().isEmpty
                                      ? null
                                      : _streetAddress2Controller.text.trim(),
                              cityId: _selectedCityId,
                              logoFile: _selectedLogo,
                            );
                      },
                    ),
                    SizedBox(height: 34.h),
                  ],
                ),
              );
            }
            if (state is GeneralSettingsSaving) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      loc.saving,
                      style: TextStyle(
                        color: context.appThemeColors.textSecondary,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              );
            }
            if (state is GeneralSettingsError) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(24.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: context.appThemeColors.textSecondary,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      TextButton(
                        onPressed: () {
                          context.read<GeneralSettingsCubit>().load();
                        },
                        child: Text(loc.retry),
                      ),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
