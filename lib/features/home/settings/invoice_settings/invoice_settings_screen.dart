import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/constant/app_texts.dart';
import '../../../../../core/di/inject.dart' as di;
import '../../../../../core/localization/localization_provider.dart';
import '../../../../../core/shared/widgets/primary_button.dart';
import '../../../../../core/utils/toast_utils.dart';
import 'cubit/invoice_settings_cubit.dart';
import 'models/invoice_reference_option.dart';
import 'ui/widgets/email_reminders_section_widget.dart';
import 'ui/widgets/internal_notes_section_widget.dart';
import 'ui/widgets/invoice_action_buttons_widget.dart';
import 'ui/widgets/invoice_reference_section_widget.dart';
import 'ui/widgets/invoice_settings_shimmer_widget.dart';
import 'ui/widgets/reference_configuration_section_widget.dart';
import 'ui/widgets/terms_and_conditions_section_widget.dart';

class InvoiceSettingsScreen extends StatefulWidget {
  const InvoiceSettingsScreen({super.key});

  @override
  State<InvoiceSettingsScreen> createState() => _InvoiceSettingsScreenState();
}

class _InvoiceSettingsScreenState extends State<InvoiceSettingsScreen> {
  InvoiceReferenceOption _selectedOption = InvoiceReferenceOption.canBeChanged;
  final TextEditingController _referenceIdentifierController =
      TextEditingController();
  String _selectedSerialNumber = '1001';
  final List<String> _serialNumbers = [
    '1001',
    '1002',
    '1003',
    '1004',
    '1005',
    '2000',
    '3000',
    '5000',
  ];
  final TextEditingController _termsAndConditionsController =
      TextEditingController();
  final TextEditingController _internalNotesController =
      TextEditingController();
  final TextEditingController _emailReminderDaysController =
      TextEditingController();
  bool _isInitialLoad = true;
  InvoiceSettingsSuccess? _originalSettings;

  @override
  void dispose() {
    _referenceIdentifierController.dispose();
    _termsAndConditionsController.dispose();
    _internalNotesController.dispose();
    _emailReminderDaysController.dispose();
    super.dispose();
  }

  void _loadSettingsData(InvoiceSettingsSuccess state) {
    _selectedOption = state.settings.referenceCanChange
        ? InvoiceReferenceOption.canBeChanged
        : InvoiceReferenceOption.cannotBeChanged;
    _referenceIdentifierController.text = state.settings.reference;
    _termsAndConditionsController.text = state.settings.termsConditions ?? '';
    _internalNotesController.text = state.settings.notes ?? '';
    _emailReminderDaysController.text = state.settings.numberOfDays.toString();
    _originalSettings = state;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<InvoiceSettingsCubit>()..loadInvoiceSettings(),
      child: Scaffold(
        backgroundColor: context.appThemeColors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: context.appThemeColors.textPrimary),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(LocalizationProvider.localizationsOf(context).invoiceSetting),
          centerTitle: true,
        ),
        body: BlocConsumer<InvoiceSettingsCubit, InvoiceSettingsState>(
          listener: (context, state) {
            if (state is InvoiceSettingsSuccess) {
              if (_isInitialLoad) {
                _loadSettingsData(state);
                _isInitialLoad = false;
              } else {
                _loadSettingsData(state);
                context.showSuccessToast(
                LocalizationProvider.localizationsOf(context)
                    .settingsSavedSuccessfully);
              }
            } else if (state is InvoiceSettingsError) {
              context.showErrorToast(state.message);
            }
          },
          builder: (context, state) {
            if (state is InvoiceSettingsLoading) {
              return const InvoiceSettingsShimmerWidget();
            }

            if (state is InvoiceSettingsError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64.sp,
                      color: AppColors.error,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      state.message,
                      style: TextStyle(
                        color: context.appThemeColors.textSecondary,
                        fontSize: 16.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    PrimaryButton(
                      title: LocalizationProvider.localizationsOf(context).retry,
                      onPressed: () {
                        context
                            .read<InvoiceSettingsCubit>()
                            .loadInvoiceSettings();
                      },
                    ),
                  ],
                ),
              );
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    LocalizationProvider.localizationsOf(context).invoiceSettingsSubtitle,
                    style: TextStyle(
                      color: context.appThemeColors.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  InvoiceReferenceSectionWidget(
                    selectedOption: _selectedOption,
                    onOptionChanged: (option) {
                      setState(() {
                        _selectedOption = option;
                      });
                    },
                  ),
                  SizedBox(height: 24.h),
                  ReferenceConfigurationSectionWidget(
                    referenceIdentifierController:
                        _referenceIdentifierController,
                    selectedSerialNumber: _selectedSerialNumber,
                    serialNumbers: _serialNumbers,
                    onSerialNumberChanged: (value) {
                      setState(() {
                        _selectedSerialNumber = value;
                      });
                    },
                    onReferenceIdentifierChanged: () {
                      setState(() {});
                    },
                  ),
                  SizedBox(height: 24.h),
                  TermsAndConditionsSectionWidget(
                    controller: _termsAndConditionsController,
                  ),
                  SizedBox(height: 24.h),
                  InternalNotesSectionWidget(
                    controller: _internalNotesController,
                  ),
                  SizedBox(height: 24.h),
                  EmailRemindersSectionWidget(
                    controller: _emailReminderDaysController,
                  ),
                  SizedBox(height: 24.h),
                  InvoiceActionButtonsWidget(
                    onDiscard: () {
                      if (_originalSettings != null) {
                        _loadSettingsData(_originalSettings!);
                        setState(() {});
                      }
                    },
                    onSave: () {
                      final cubit = context.read<InvoiceSettingsCubit>();
                      cubit.updateInvoiceSettings(
                        referenceCanChange:
                            _selectedOption ==
                            InvoiceReferenceOption.canBeChanged,
                        reference: _referenceIdentifierController.text.trim(),
                        termsConditions: _termsAndConditionsController.text
                            .trim(),
                        notes: _internalNotesController.text.trim(),
                        numberOfDays:
                            int.tryParse(
                              _emailReminderDaysController.text.trim(),
                            ) ??
                            30,
                      );
                    },
                  ),
                  SizedBox(height: 64.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
