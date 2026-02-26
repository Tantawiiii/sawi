import 'package:barcode/barcode.dart';
import 'package:dio/dio.dart' as dio;
import 'package:http_parser/http_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image/image.dart' as img;
import 'dart:typed_data';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/di/inject.dart' as di;
import '../../../../core/localization/localization_service.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/shared/widgets/app_text_field.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../settings/product_settings/models/product_settings_model.dart';
import '../../settings/product_settings/repository/product_settings_repository.dart';
import '../cubit/edit_product_cubit.dart';
import '../cubit/product_details_cubit.dart';
import '../models/product_details_model.dart';

class EditProductScreen extends StatefulWidget {
  final ProductDetailsModel product;

  const EditProductScreen({super.key, required this.product});

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameEnController = TextEditingController();
  final _nameArController = TextEditingController();
  final _descriptionEnController = TextEditingController();
  final _descriptionArController = TextEditingController();
  final _unitPriceController = TextEditingController();
  final _serialNumberController = TextEditingController();
  final _barcodeTextController = TextEditingController();

  ProductSettingsModel? _productSettings;

  ProductDetailsModel? _product;

  int? _selectedUnitMeasureId;
  int? _selectedTaxSettingId;
  int? _selectedProductTypeId;
  bool _isActive = true;

  List<Map<String, dynamic>> _unitMeasures = [];
  List<Map<String, dynamic>> _taxSettings = [];
  List<Map<String, dynamic>> _productTypes = [];
  bool _isLoadingUnitMeasures = false;
  bool _isLoadingTaxSettings = false;
  bool _isLoadingProductTypes = false;

  @override
  void initState() {
    super.initState();
    _loadProductSettings();
    _loadUnitMeasures();
    _loadTaxSettings();
    _loadProductTypes();
  }

  @override
  void dispose() {
    _nameEnController.dispose();
    _nameArController.dispose();
    _descriptionEnController.dispose();
    _descriptionArController.dispose();
    _unitPriceController.dispose();
    _serialNumberController.dispose();
    _barcodeTextController.dispose();
    super.dispose();
  }

  void _initializeForm() {
    final p = _product!;
    _nameEnController.text = p.nameEn.isNotEmpty ? p.nameEn : p.name;
    _nameArController.text = p.nameAr.isNotEmpty ? p.nameAr : p.name;
    _descriptionEnController.text =
        p.descriptionEn.isNotEmpty ? p.descriptionEn : (p.description ?? '');
    _descriptionArController.text =
        p.descriptionAr.isNotEmpty ? p.descriptionAr : (p.description ?? '');
    _unitPriceController.text = p.unitPrice;
    _serialNumberController.text = p.serialNumber;
    _barcodeTextController.text = p.barcodeText ?? '';
    _isActive = p.isActive;
    if (p.unitMeasureId != null) _selectedUnitMeasureId = p.unitMeasureId;
    if (p.taxSettingId != null) _selectedTaxSettingId = p.taxSettingId;
    if (p.productTypeId != null) _selectedProductTypeId = p.productTypeId;
  }

  Future<void> _loadProductSettings() async {
    try {
      final repo = di.sl<ProductSettingsRepository>();
      final lang = di.sl<LocalizationService>().currentLanguageCode;
      final settings = await repo.getProductSettings(lang: lang);
      if (!mounted) return;
      setState(() => _productSettings = settings);
    } catch (_) {}
  }

  String _buildBarcodeTextFromSettings() {
    final items = _productSettings?.barcodeItems ?? [];
    if (items.isEmpty) {
      return _serialNumberController.text.trim().isNotEmpty
          ? _serialNumberController.text.trim()
          : _barcodeTextController.text.trim();
    }
    final lang = di.sl<LocalizationService>().currentLanguageCode;
    final isAr = lang == 'ar';
    final parts = <String>[];
    for (final item in items) {
      switch (item) {
        case 'selling_piece':
          parts.add('1');
          break;
        case 'product_name':
          parts.add(isAr
              ? _nameArController.text.trim()
              : _nameEnController.text.trim());
          break;
        case 'company_name':
          final company = _productSettings?.company;
          parts.add(isAr ? (company?.nameAr ?? '') : (company?.nameEn ?? ''));
          break;
        case 'serial_number':
          parts.add(_serialNumberController.text.trim());
          break;
        default:
          parts.add(item);
      }
    }
    final text = parts.where((s) => s.isNotEmpty).join('-');
    return text.isEmpty ? _barcodeTextController.text.trim() : text;
  }

  String _generateBarcodeSvg(String text) {
    if (text.isEmpty) return '';
    final code128 = Barcode.code128();
    return code128.toSvg(
      text,
      width: 300,
      height: 80,
      drawText: false,
    );
  }

  Uint8List _generateBarcodePng(String text) {
    if (text.isEmpty) return Uint8List(0);
    
    // Create an image
    // Note: The barcode package calculates widths based on the input text and constraints.
    // We pass a large enough width.
    const double width = 600;
    const double height = 200;
    
    final image = img.Image(width: width.toInt(), height: height.toInt());
    img.fill(image, color: img.ColorRgb8(255, 255, 255)); // White background

    final barcode = Barcode.code128();

    final barcodeData = barcode.make(text, width: width, height: height, drawText: false);

    
    double currentX = 0;

    
    for (final element in barcodeData) {
      if (element is BarcodeBar) {

        
        if (element.black) {
          img.fillRect(
            image,
            x1: currentX.toInt(),
            y1: 0,

            x2: (currentX + element.width).toInt(),
            y2: height.toInt(),
            color: img.ColorRgb8(0, 0, 0),
          );
        }
        currentX += element.width;
      }
    }

    return img.encodePng(image);
  }

  Future<void> _loadUnitMeasures() async {
    setState(() => _isLoadingUnitMeasures = true);
    try {
      final repo = di.sl<ProductSettingsRepository>();
      final lang = di.sl<LocalizationService>().currentLanguageCode;
      final list = await repo.getUnitMeasures(
        lang: lang,
        page: 1,
        perPage: 100,
      );
      if (!mounted) return;
      setState(() {
        _unitMeasures = list
            .map(
              (item) => {
                'id': item.id,
                'name_en': item.nameEn,
                'name_ar': item.nameAr,
              },
            )
            .toList();
        if (_selectedUnitMeasureId == null && widget.product.unitMeasure != null) {
          for (final item in _unitMeasures) {
            if (item['name_en'] == widget.product.unitMeasure ||
                item['name_ar'] == widget.product.unitMeasure) {
              _selectedUnitMeasureId = item['id'] as int;
              break;
            }
          }
        }
      });
    } catch (e) {

    } finally {
      if (mounted) {
        setState(() => _isLoadingUnitMeasures = false);
      }
    }
  }

  Future<void> _loadTaxSettings() async {
    setState(() => _isLoadingTaxSettings = true);
    try {
      final apiService = di.sl<ApiService>();
      final lang = di.sl<LocalizationService>().currentLanguageCode;
      final response = await apiService.get(
        ApiConstants.taxSettings,
        queryParameters: {'lang': lang, 'per_page': 100},
      );

      if (response.statusCode == 200) {
        final data = response.data['data'] as List<dynamic>?;
        if (data != null) {
          setState(() {
            _taxSettings = data
                .map(
                  (item) => {
                    'id': item['id'] as int,
                    'name': item['name'] as String? ?? '',
                    'percentage': item['percentage'] as int? ?? 0,
                  },
                )
                .toList();
            if (_selectedTaxSettingId == null && widget.product.taxSetting != null) {
              for (final item in _taxSettings) {
                if (item['name'] == widget.product.taxSetting!.name) {
                  _selectedTaxSettingId = item['id'] as int;
                  break;
                }
              }
            }
          });
        }
      }
    } catch (e) {
      // Handle error silently or show snackbar
    } finally {
      setState(() => _isLoadingTaxSettings = false);
    }
  }

  Future<void> _loadProductTypes() async {
    setState(() => _isLoadingProductTypes = true);
    try {
      final apiService = di.sl<ApiService>();
      final lang = di.sl<LocalizationService>().currentLanguageCode;
      final response = await apiService.get(
        ApiConstants.productTypes,
        queryParameters: {'lang': lang},
      );

      if (response.statusCode == 200) {
        final data = response.data['data'] as List<dynamic>?;
        if (data != null) {
          setState(() {
            _productTypes = data
                .map(
                  (item) => {
                    'id': item['id'] as int,
                    'name': item['name'] as String? ?? '',
                    'is_active': item['is_active'] as int? ?? 1,
                  },
                )
                .where((item) => item['is_active'] == 1)
                .toList();
            if (_selectedProductTypeId == null && widget.product.productType != null) {
              for (final item in _productTypes) {
                if (item['name'] == widget.product.productType) {
                  _selectedProductTypeId = item['id'] as int;
                  break;
                }
              }
            }
          });
        }
      }
    } catch (e) {
      // Handle error silently or show snackbar
    } finally {
      setState(() => _isLoadingProductTypes = false);
    }
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final loc = LocalizationProvider.localizationsOf(context);

    if (_selectedUnitMeasureId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.pleaseSelectUnitMeasure),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (_selectedTaxSettingId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.pleaseSelectTaxSetting),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final nameAr = _nameArController.text.trim();
    if (nameAr.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.pleaseEnterProductNameArabic),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final barcodeTextRaw = _buildBarcodeTextFromSettings();
    if (barcodeTextRaw.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.pleaseEnterBarcodeText),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    // API allows max 25 characters for barcode_text
    final barcodeText = barcodeTextRaw.length > 25
        ? barcodeTextRaw.substring(0, 25)
        : barcodeTextRaw;

    final data = <String, dynamic>{
      'name_en': _nameEnController.text.trim(),
      'name_ar': nameAr,
      'description_en': _descriptionEnController.text.trim(),
      'description_ar': _descriptionArController.text.trim(),
      'unit_measure_id': _selectedUnitMeasureId,
      'tax_setting_id': _selectedTaxSettingId,
      'unit_price': _unitPriceController.text.trim(),
      'serial_number': _serialNumberController.text.trim(),
      'barcode_text': barcodeText,
      'is_active': _isActive ? 1 : 0,
    };

    // Product type is required according to API error
    if (_selectedProductTypeId != null) {
      data['product_type_id'] = _selectedProductTypeId;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.pleaseSelectProductType),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    // Generate barcode image as PNG.
    final barcodePng = _generateBarcodePng(barcodeText);
    if (barcodePng.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.pleaseEnterBarcodeText),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    data['barcode_image'] = dio.MultipartFile.fromBytes(
      barcodePng,
      filename: 'barcode.png',
      contentType: MediaType('image', 'png'),
    );

    if (!mounted) return;

    context.read<ProductDetailsCubit>().updateProduct(
      productId: widget.product.id,
      lang: di.sl<LocalizationService>().currentLanguageCode,
      data: data,
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return BlocConsumer<EditProductCubit, EditProductState>(
      listener: (context, state) {
        if (state is EditProductLoaded &&
            (_product == null || _product!.id != state.product.id)) {
          setState(() {
            _product = state.product;
            _initializeForm();
          });
        }
      },
      builder: (context, editState) {
        if (editState is EditProductLoading || editState is EditProductInitial) {
          return Scaffold(
            backgroundColor: context.appThemeColors.background,
            appBar: AppBar(
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: context.appThemeColors.textPrimary),
                onPressed: () => Navigator.of(context).pop(),
              ),
              title: Text(
                loc.editProduct,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              centerTitle: true,
            ),
            body: Center(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: CircularProgressIndicator(
                  color: context.appThemeColors.textPrimary,
                ),
              ),
            ),
          );
        }
        if (editState is EditProductError) {
          return Scaffold(
            backgroundColor: context.appThemeColors.background,
            appBar: AppBar(
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: context.appThemeColors.textPrimary),
                onPressed: () => Navigator.of(context).pop(),
              ),
              title: Text(
                loc.editProduct,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              centerTitle: true,
            ),
            body: Center(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Text(
                  editState.message,
                  style: TextStyle(color: context.appThemeColors.textSecondary),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }
        if (editState is! EditProductLoaded) {
          return const SizedBox.shrink();
        }
        return BlocListener<ProductDetailsCubit, ProductDetailsState>(
          listener: (context, state) {
            if (state is ProductDetailsUpdateSuccess) {
              final loc = LocalizationProvider.localizationsOf(context);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(loc.productUpdatedSuccessfully),
                  backgroundColor: AppColors.success,
                ),
              );
            } else if (state is ProductDetailsUpdateError) {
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
            icon: Icon(
              Icons.arrow_back,
              color: context.appThemeColors.textPrimary,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            loc.editProduct,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  loc.nameEnglish,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                AppTextField(
                  controller: _nameEnController,
                  hint: loc.nameEnglish,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.pleaseEnterProductNameEnglish;
                    }
                    if (value.length > 255) {
                      return loc.nameMustBeLessThan255;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                Text(
                  loc.nameArabic,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                AppTextField(
                  controller: _nameArController,
                  hint: loc.nameArabic,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.pleaseEnterProductNameArabic;
                    }
                    if (value.length > 255) {
                      return loc.nameMustBeLessThan255;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                Text(
                  loc.descriptionEnglish,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                AppTextField(
                  controller: _descriptionEnController,
                  hint: loc.descriptionEnglish,
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.pleaseEnterDescriptionEnglish;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                Text(
                  loc.descriptionArabic,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                AppTextField(
                  controller: _descriptionArController,
                  hint: loc.descriptionArabic,
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.pleaseEnterDescriptionArabic;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),

                _buildDropdown(
                  loc: loc,
                  label: loc.unitMeasure,
                  value: _selectedUnitMeasureId,
                  items: _unitMeasures,
                  isLoading: _isLoadingUnitMeasures,
                  onChanged: (value) {
                    setState(() {
                      _selectedUnitMeasureId = value;
                    });
                  },
                  getDisplayText: (item) {
                    final lang = di.sl<LocalizationService>().currentLanguageCode;
                    return lang == 'ar'
                        ? (item['name_ar'] as String? ?? '')
                        : (item['name_en'] as String? ?? '');
                  },
                ),
                SizedBox(height: 16.h),
                _buildDropdown(
                  loc: loc,
                  label: loc.taxSetting,
                  value: _selectedTaxSettingId,
                  items: _taxSettings,
                  isLoading: _isLoadingTaxSettings,
                  onChanged: (value) {
                    setState(() {
                      _selectedTaxSettingId = value;
                    });
                  },
                  getDisplayText: (item) =>
                      '${item['name']} (${item['percentage']}%)',
                ),
                SizedBox(height: 16.h),
                _buildDropdown(
                  loc: loc,
                  label: loc.productTypeOptional,
                  value: _selectedProductTypeId,
                  items: _productTypes,
                  isLoading: _isLoadingProductTypes,
                  onChanged: (value) {
                    setState(() {
                      _selectedProductTypeId = value;
                    });
                  },
                  getDisplayText: (item) => item['name'] as String,
                  isRequired: true,
                ),
                SizedBox(height: 16.h),
                Text(
                  loc.unitPrice,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                AppTextField(
                  controller: _unitPriceController,
                  hint: loc.unitPrice,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.pleaseEnterUnitPrice;
                    }
                    if (double.tryParse(value) == null) {
                      return loc.pleaseEnterValidNumber;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                Text(
                  loc.serialNumber,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                AppTextField(
                  controller: _serialNumberController,
                  hint: loc.serialNumber,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.pleaseEnterSerialNumber;
                    }
                    if (value.length != 10) {
                      return loc.serialNumberMustBe10Characters;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                Text(
                  loc.barcodeText,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                _buildGeneratedBarcodeSection(loc),
                SizedBox(height: 16.h),
                SwitchListTile(
                  title: Text(
                    loc.isActive,
                    style: TextStyle(color: context.appThemeColors.textPrimary),
                  ),
                  value: _isActive,
                  onChanged: (value) {
                    setState(() {
                      _isActive = value;
                    });
                  },
                ),
                SizedBox(height: 32.h),
                BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
                  builder: (context, state) {
                    final isLoading = state is ProductDetailsUpdating;
                    return SizedBox(
                      width: double.infinity,
                      child: PrimaryButton(
                        title: loc.updateProduct,
                        onPressed: isLoading ? null : _handleSubmit,
                        isLoading: isLoading,
                        backgroundColor: AppColors.secondary,
                        foregroundColor: context.appThemeColors.textPrimary,
                        height: 52.h,
                      ),
                    );
                  },

                ),

                SizedBox(height: 42.h),
              ],
            ),
          ),
        ),
      ),
    );
      },
    );
  }

  Widget _buildDropdown({
    required dynamic loc,
    required String label,
    required int? value,
    required List<Map<String, dynamic>> items,
    required bool isLoading,
    required Function(int?) onChanged,
    required String Function(Map<String, dynamic>) getDisplayText,
    bool isRequired = true,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: context.appThemeColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.appThemeColors.border),
      ),
      child: DropdownButtonFormField<int>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: context.appThemeColors.textTertiary),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          suffixIcon: Icon(
            Icons.arrow_forward_ios,
            size: 16.sp,
            color: context.appThemeColors.textSecondary,
          ),
        ),
        dropdownColor: context.appThemeColors.surface,
        style: TextStyle(color: context.appThemeColors.textPrimary),
        items: isLoading
            ? null
            : items.map((item) {
                final id = item['id'] as int;
                final displayText = getDisplayText(item);
                return DropdownMenuItem<int>(
                  value: id,
                  child: Text(displayText),
                );
              }).toList(),
        onChanged: isLoading ? null : onChanged,
        validator: isRequired
            ? (value) {
                if (value == null) {
                  return '${loc.pleaseSelect} $label';
                }
                return null;
              }
            : null,
      ),
    );
  }

  Widget _buildGeneratedBarcodeSection(dynamic loc) {
    final barcodeText = _buildBarcodeTextFromSettings();
    final barcodeSvg = _generateBarcodeSvg(barcodeText);
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.appThemeColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            barcodeText.isEmpty ? loc.barcodeText : barcodeText,
            style: TextStyle(
              color: barcodeText.isEmpty
                  ? context.appThemeColors.textTertiary
                  : context.appThemeColors.textPrimary,
              fontSize: 14.sp,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          if (barcodeSvg.isNotEmpty) ...[
            SizedBox(height: 12.h),
            Container(
              height: 80.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Center(
                child: SvgPicture.string(
                  barcodeSvg,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
