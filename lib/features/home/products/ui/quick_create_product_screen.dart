import 'package:flutter/material.dart';

import '../../../../core/localization/localization_service.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/utils/toast_utils.dart';
import '../repository/products_repository.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_constants.dart';

class QuickCreateProductScreen extends StatefulWidget {
  const QuickCreateProductScreen({super.key});

  @override
  State<QuickCreateProductScreen> createState() =>
      _QuickCreateProductScreenState();
}

class _QuickCreateProductScreenState extends State<QuickCreateProductScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameEnController = TextEditingController();
  final _nameArController = TextEditingController();
  final _descEnController = TextEditingController();
  final _descArController = TextEditingController();
  final _serialController = TextEditingController();
  final _barcodeTextController = TextEditingController();
  final _barcodeImageController = TextEditingController();
  final _unitPriceController = TextEditingController(text: '0.00');

  int? _unitMeasureId;
  int? _taxSettingId;
  bool _isSubmitting = false;
  List<Map<String, dynamic>> _unitMeasures = [];
  bool _isLoadingUnits = true;

  @override
  void initState() {
    super.initState();
    _loadUnitMeasures();
  }

  @override
  void dispose() {
    _nameEnController.dispose();
    _nameArController.dispose();
    _descEnController.dispose();
    _descArController.dispose();
    _serialController.dispose();
    _barcodeTextController.dispose();
    _barcodeImageController.dispose();
    _unitPriceController.dispose();
    super.dispose();
  }

  Future<void> _loadUnitMeasures() async {
    try {
      final api = di.sl<ApiService>();
      final response = await api.get(
        ApiConstants.unitMeasures,
        queryParameters: {
          'per_page': 10,
          'page': 1,
          'lang': di.sl<LocalizationService>().currentLanguageCode,
        },
      );

      if (!mounted) return;

      if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
        final data =
            (response.data as Map<String, dynamic>)['data'] as List<dynamic>? ??
                [];
        setState(() {
          _unitMeasures = data
              .whereType<Map<String, dynamic>>()
              .map(
                (e) => {
                  'id': (e['id'] as num).toInt(),
                  'name': e['name'] as String? ?? '',
                },
              )
              .toList();
          _isLoadingUnits = false;
        });
      } else {
        setState(() => _isLoadingUnits = false);
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoadingUnits = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_unitMeasureId == null || _taxSettingId == null) {
      final loc = LocalizationProvider.localizationsOf(context);
      context.showErrorToast(loc.pleaseSelectUnitMeasure);
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final repo = di.sl<ProductsRepository>();

      await repo.createProduct(
        nameEn: _nameEnController.text.trim(),
        nameAr: _nameArController.text.trim(),
        descriptionEn: _descEnController.text.trim(),
        descriptionAr: _descArController.text.trim(),
        unitMeasureId: _unitMeasureId!,
        taxSettingId: _taxSettingId!,
        unitPrice: _unitPriceController.text.trim().isNotEmpty
            ? _unitPriceController.text.trim()
            : '0',
        serialNumber: _serialController.text.trim(),
        barcodeText: _barcodeTextController.text.trim(),
        barcodeImage: _barcodeImageController.text.trim(),
      );

      if (!mounted) return;
      final loc = LocalizationProvider.localizationsOf(context);
      context.showSuccessToast(loc.create);
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      context.showErrorToast(e.toString());
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);

    return Scaffold(
      backgroundColor: context.appThemeColors.background,
      appBar: AppBar(
        backgroundColor: context.appThemeColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: context.appThemeColors.textPrimary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          '${loc.create} ${loc.product}',
          style: TextStyle(
            color: context.appThemeColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildLabel(context, loc.nameArabic),
                TextFormField(
                  controller: _nameArController,
                  decoration: _inputDecoration(
                    context,
                    loc.pleaseEnterProductNameArabic,
                  ),
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? loc.pleaseEnterProductNameArabic : null,
                ),
                SizedBox(height: 12.h),
                _buildLabel(context, loc.nameEnglish),
                TextFormField(
                  controller: _nameEnController,
                  decoration: _inputDecoration(
                    context,
                    loc.pleaseEnterProductNameEnglish,
                  ),
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? loc.pleaseEnterProductNameEnglish : null,
                ),
                SizedBox(height: 12.h),
                _buildLabel(context, loc.descriptionArabic),
                TextFormField(
                  controller: _descArController,
                  maxLines: 3,
                  decoration: _inputDecoration(
                    context,
                    loc.descriptionArabic,
                  ),
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? loc.descriptionArabic : null,
                ),
                SizedBox(height: 12.h),
                _buildLabel(context, loc.descriptionEnglish),
                TextFormField(
                  controller: _descEnController,
                  maxLines: 3,
                  decoration: _inputDecoration(
                    context,
                    loc.descriptionEnglish,
                  ),
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? loc.descriptionEnglish : null,
                ),
                SizedBox(height: 12.h),
                _buildLabel(context, loc.serialNumber),
                TextFormField(
                  controller: _serialController,
                  maxLength: 10,
                  decoration: _inputDecoration(
                    context,
                    loc.pleaseEnterSerialNumber,
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return loc.pleaseEnterSerialNumber;
                    }
                    if (v.trim().length != 10) {
                      return loc.serialNumberMustBe10Characters;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel(context, loc.unitPrice),
                          TextFormField(
                            controller: _unitPriceController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: _inputDecoration(context, '0.00'),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return loc.pleaseEnterUnitPrice;
                              }
                              if (double.tryParse(v.trim()) == null) {
                                return loc.pleaseEnterValidNumber;
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel(context, loc.unitMeasure),
                          _isLoadingUnits
                              ? Padding(
                                  padding:
                                      EdgeInsets.symmetric(vertical: 12.h),
                                  child: SizedBox(
                                    height: 24.h,
                                    width: 24.h,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                )
                              : DropdownButtonFormField<int>(
                                  value: _unitMeasureId,
                                  items: _unitMeasures
                                      .map(
                                        (u) => DropdownMenuItem<int>(
                                          value: u['id'] as int,
                                          child: Text(u['name'] as String),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (v) =>
                                      setState(() => _unitMeasureId = v),
                                  decoration: _inputDecoration(
                                    context,
                                    loc.unitMeasure,
                                  ),
                                  validator: (v) => v == null
                                      ? loc.pleaseSelectUnitMeasure
                                      : null,
                                ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                _buildLabel(context, loc.barcodeText),
                TextFormField(
                  controller: _barcodeTextController,
                  decoration: _inputDecoration(
                    context,
                    loc.pleaseEnterBarcodeText,
                  ),
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? loc.pleaseEnterBarcodeText : null,
                ),
                SizedBox(height: 12.h),
                _buildLabel(context, loc.barcodeImage),
                TextFormField(
                  controller: _barcodeImageController,
                  decoration: _inputDecoration(
                    context,
                    loc.pleaseEnterBarcodeImage,
                  ),
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? loc.pleaseEnterBarcodeImage : null,
                ),
                SizedBox(height: 12.h),
                _buildLabel(context, loc.tax),
                DropdownButtonFormField<int>(
                  value: _taxSettingId,
                  items: const [
                    DropdownMenuItem(
                      value: 1,
                      child: Text('1'),
                    ),
                  ],
                  onChanged: (v) => setState(() => _taxSettingId = v),
                  decoration: _inputDecoration(
                    context,
                    loc.tax,
                  ),
                  validator: (v) =>
                      v == null ? loc.pleaseSelectTaxSetting : null,
                ),
                SizedBox(height: 24.h),
                PrimaryButton(
                  title: loc.create,
                  onPressed: _isSubmitting ? null : _submit,
                  isLoading: _isSubmitting,
                  height: 48.h,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(BuildContext context, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Text(
        text,
        style: TextStyle(
          color: context.appThemeColors.textPrimary,
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(BuildContext context, String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: context.appThemeColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: BorderSide(
          color: context.appThemeColors.border.withOpacity(0.3),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: BorderSide(
          color: context.appThemeColors.border.withOpacity(0.3),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.2,
        ),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 10.h,
      ),
    );
  }
}
