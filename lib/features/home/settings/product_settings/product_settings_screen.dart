import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/constant/app_texts.dart';
import '../../../../../core/localization/localization_provider.dart';
import '../../../../../core/shared/widgets/primary_button.dart';
import '../../../../../core/localization/localization_service.dart';
import '../../../../../core/di/inject.dart' as di;
import '../../../../../core/utils/toast_utils.dart';
import 'repository/product_settings_repository.dart';
import 'cubit/product_settings_cubit.dart';
import 'models/product_settings_model.dart';
import 'models/product_type_model.dart';
import 'models/unit_measure_model.dart';
import 'ui/widgets/add_product_type_dialog.dart';
import 'ui/widgets/add_unit_measure_dialog.dart';
import 'ui/widgets/barcode_print_settings_section_widget.dart';
import 'ui/widgets/delete_confirmation_dialog.dart';
import 'ui/widgets/product_action_buttons_widget.dart';
import 'ui/widgets/product_rules_section_widget.dart';
import 'ui/widgets/product_types_section_widget.dart';
import 'ui/widgets/unit_measures_section_widget.dart';

class ProductSettingsScreen extends StatefulWidget {
  const ProductSettingsScreen({super.key});

  @override
  State<ProductSettingsScreen> createState() => _ProductSettingsScreenState();
}

class _ProductSettingsScreenState extends State<ProductSettingsScreen> {
  bool _allowRepeatedSerialNumber = true;
  bool _allowRepeatedBarcode = true;

  bool _includeSellingPrice = true;
  bool _includeProductName = false;
  bool _includeCompanyName = true;
  bool _includeSerialNumber = false;

  List<ProductTypeModel> _productTypes = [];
  List<UnitMeasureModel> _unitMeasures = [];

  bool _isInitialLoad = true;
  ProductSettingsModel? _originalSettings;

  String get _currentLang =>
      di.sl<LocalizationService>().currentLanguageCode;

  @override
  void initState() {
    super.initState();
    _loadProductTypes();
    _loadUnitMeasures();
  }

  Future<void> _loadProductTypes() async {
    final repo = di.sl<ProductSettingsRepository>();
    try {
      final types = await repo.getProductTypes(lang: _currentLang);
      if (!mounted) return;
      setState(() {
        _productTypes = types;
      });
    } catch (e) {
      if (!mounted) return;
      context.showErrorToast(e.toString());
    }
  }

  Future<void> _loadUnitMeasures() async {
    final repo = di.sl<ProductSettingsRepository>();
    try {
      final measures = await repo.getUnitMeasures(
        lang: _currentLang,
        page: 1,
        perPage: 10,
      );
      if (!mounted) return;
      setState(() {
        _unitMeasures = measures;
      });
    } catch (e) {
      if (!mounted) return;
      context.showErrorToast(e.toString());
    }
  }

  Future<void> _showAddProductTypeDialog() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AddProductTypeDialog(
          onCreated: (created) {
            if (!mounted) return;
            setState(() {
              _productTypes.add(created);
            });
          },
        );
      },
    );
  }

  Future<void> _showAddUnitMeasureDialog() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AddUnitMeasureDialog(
          onSaved: (created) {
            if (!mounted) return;
            setState(() {
              _unitMeasures.add(created);
            });
          },
        );
      },
    );
  }

  Future<void> _showEditUnitMeasureDialog(
    UnitMeasureModel measure,
    int index,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AddUnitMeasureDialog(
          initial: measure,
          onSaved: (updated) {
            if (!mounted) return;
            setState(() {
              _unitMeasures[index] = updated;
            });
          },
        );
      },
    );
  }

  void _loadSettingsData(ProductSettingsSuccess state) {
    final settings = state.settings;

    _allowRepeatedSerialNumber = settings.repeatedSerialNumber;
    _allowRepeatedBarcode = settings.repeatedBarcode;

    final items = settings.barcodeItems;
    _includeSellingPrice = items.contains('selling_piece');
    _includeProductName = items.contains('product_name');
    _includeCompanyName = items.contains('company_name');
    _includeSerialNumber = items.contains('serial_number');

    _originalSettings = settings;
  }

  void _showDeleteConfirmationDialog({
    required BuildContext context,
    required String title,
    required String message,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (context) => DeleteConfirmationDialog(
        title: title,
        message: message,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return BlocProvider(
      create: (context) => di.sl<ProductSettingsCubit>()
        ..loadProductSettings(lang: _currentLang),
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
          title: Text(loc.productSetting, style: TextStyle(fontSize: 16.sp)),
          centerTitle: true,
        ),
        body: BlocConsumer<ProductSettingsCubit, ProductSettingsState>(
          listener: (context, state) {
            if (state is ProductSettingsSuccess) {
              if (_isInitialLoad) {
                _loadSettingsData(state);
                _isInitialLoad = false;
              } else {
                _loadSettingsData(state);
                context.showSuccessToast(
                  LocalizationProvider.localizationsOf(context)
                      .settingsSavedSuccessfully);
              }
            } else if (state is ProductSettingsError) {
              context.showErrorToast(state.message);
            }
          },
          builder: (context, state) {
            if (state is ProductSettingsLoading) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.secondary),
              );
            }

            if (state is ProductSettingsError) {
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
                            .read<ProductSettingsCubit>()
                            .loadProductSettings(lang: _currentLang);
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
                    loc.productSettingsSubtitle,
                    style: TextStyle(
                      color: context.appThemeColors.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  ProductRulesSectionWidget(
                    allowRepeatedSerialNumber: _allowRepeatedSerialNumber,
                    allowRepeatedBarcode: _allowRepeatedBarcode,
                    onSerialNumberChanged: (value) {
                      setState(() {
                        _allowRepeatedSerialNumber = value;
                      });
                    },
                    onBarcodeChanged: (value) {
                      setState(() {
                        _allowRepeatedBarcode = value;
                      });
                    },
                  ),

                  SizedBox(height: 24.h),
                  BarcodePrintSettingsSectionWidget(
                    includeSellingPrice: _includeSellingPrice,
                    includeProductName: _includeProductName,
                    includeCompanyName: _includeCompanyName,
                    includeSerialNumber: _includeSerialNumber,
                    onSellingPriceChanged: (value) {
                      setState(() {
                        _includeSellingPrice = value;
                      });
                    },
                    onProductNameChanged: (value) {
                      setState(() {
                        _includeProductName = value;
                      });
                    },
                    onCompanyNameChanged: (value) {
                      setState(() {
                        _includeCompanyName = value;
                      });
                    },
                    onSerialNumberChanged: (value) {
                      setState(() {
                        _includeSerialNumber = value;
                      });
                    },
                  ),
                  SizedBox(height: 24.h),
                  ProductActionButtonsWidget(
                    onDiscard: () {
                      if (_originalSettings != null) {
                        setState(() {
                          final settings = _originalSettings!;
                          _allowRepeatedSerialNumber =
                              settings.repeatedSerialNumber;
                          _allowRepeatedBarcode = settings.repeatedBarcode;

                          final items = settings.barcodeItems;
                          _includeSellingPrice = items.contains(
                            'selling_piece',
                          );
                          _includeProductName = items.contains('product_name');
                          _includeCompanyName = items.contains('company_name');
                          _includeSerialNumber = items.contains(
                            'serial_number',
                          );
                        });
                      } else {
                        setState(() {
                          _allowRepeatedSerialNumber = true;
                          _allowRepeatedBarcode = true;
                          _includeSellingPrice = true;
                          _includeProductName = false;
                          _includeCompanyName = true;
                          _includeSerialNumber = false;
                        });
                      }
                    },
                    onSave: () {
                      final barcodeItems = <String>[];
                      if (_includeSellingPrice) {
                        barcodeItems.add('selling_piece');
                      }
                      if (_includeProductName) {
                        barcodeItems.add('product_name');
                      }
                      if (_includeCompanyName) {
                        barcodeItems.add('company_name');
                      }
                      if (_includeSerialNumber) {
                        barcodeItems.add('serial_number');
                      }

                      context
                          .read<ProductSettingsCubit>()
                          .updateProductSettings(
                            lang: _currentLang,
                            repeatedSerialNumber: _allowRepeatedSerialNumber,
                            repeatedBarcode: _allowRepeatedBarcode,
                            barcodeItems: barcodeItems,
                          );
                    },
                  ),
                  SizedBox(height: 24.h),
                  ProductTypesSectionWidget(
                    productTypes: _productTypes,
                    onToggleActive: (index) async {
                      final repo = di.sl<ProductSettingsRepository>();
                      final current = _productTypes[index];
                      final newActive = !current.isActive;

                      setState(() {
                        _productTypes[index] =
                            current.copyWith(isActive: newActive);
                      });

                      try {
                        await repo.updateProductType(
                          id: current.id,
                          lang: _currentLang,
                          isActive: newActive,
                        );
                      } catch (e) {
                        if (!mounted) return;
                        setState(() {
                          _productTypes[index] = current;
                        });
                        context.showErrorToast(e.toString());
                      }
                    },
                    onDelete: (index) {
                      _showDeleteConfirmationDialog(
                        context: context,
                        title: loc.deleteProductType,
                        message: loc.deleteProductTypeConfirmation,
                        onConfirm: () async {
                          final repo = di.sl<ProductSettingsRepository>();
                          final type = _productTypes[index];
                          try {
                            await repo.deleteProductType(
                              id: type.id,
                              lang: _currentLang,
                            );
                            if (!mounted) return;
                            setState(() {
                              _productTypes.removeAt(index);
                            });
                            context.showSuccessToast(
                              loc.productDeletedSuccessfully,
                            );
                          } catch (e) {
                            if (!mounted) return;
                            context.showErrorToast(e.toString());
                          }
                        },
                      );
                    },
                    onAdd: _showAddProductTypeDialog,
                  ),
                  SizedBox(height: 24.h),
                  UnitMeasuresSectionWidget(
                    unitMeasures: _unitMeasures,
                    onEdit: (index) {
                      _showEditUnitMeasureDialog(_unitMeasures[index], index);
                    },
                    onDelete: (index) {
                      _showDeleteConfirmationDialog(
                        context: context,
                        title: loc.deleteProduct,
                        message: loc.deleteProductConfirmation,
                        onConfirm: () async {
                          final repo = di.sl<ProductSettingsRepository>();
                          final measure = _unitMeasures[index];
                          try {
                            await repo.deleteUnitMeasure(
                              id: measure.id,
                              lang: _currentLang,
                            );
                            if (!mounted) return;
                            setState(() {
                              _unitMeasures.removeAt(index);
                            });
                            context.showSuccessToast(
                              loc.productDeletedSuccessfully,
                            );
                          } catch (e) {
                            if (!mounted) return;
                            context.showErrorToast(e.toString());
                          }
                        },
                      );
                    },
                    onAdd: _showAddUnitMeasureDialog,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
