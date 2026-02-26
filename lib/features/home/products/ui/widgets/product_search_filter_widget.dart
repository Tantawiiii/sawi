import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';

class ProductSearchFilterWidget extends StatefulWidget {
  final Function(
    String serialNumber,
    String productName,
    String barcode,
    String category,
  )?
  onSearch;
  final VoidCallback? onReset;
  final List<String>? categories;

  const ProductSearchFilterWidget({
    super.key,
    this.onSearch,
    this.onReset,
    this.categories,
  });

  @override
  State<ProductSearchFilterWidget> createState() =>
      _ProductSearchFilterWidgetState();
}

class _ProductSearchFilterWidgetState extends State<ProductSearchFilterWidget> {
  final TextEditingController _serialNumberController = TextEditingController();
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _barcodeController = TextEditingController();

  String? _selectedCategory;

  @override
  void dispose() {
    _serialNumberController.dispose();
    _productNameController.dispose();
    _barcodeController.dispose();
    super.dispose();
  }

  void _handleSearch() {
    final loc = LocalizationProvider.localizationsOf(context);
    final categoryToSend =
        _selectedCategory == null || _selectedCategory == loc.allCategories
            ? ''
            : _selectedCategory!;
    widget.onSearch?.call(
      _serialNumberController.text,
      _productNameController.text,
      _barcodeController.text,
      categoryToSend,
    );
  }

  void _handleReset() {
    setState(() {
      _serialNumberController.clear();
      _productNameController.clear();
      _barcodeController.clear();
      _selectedCategory = null;
    });
    widget.onReset?.call();
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.appThemeColors.border.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            loc.searchAndFilter,
            style: TextStyle(
              color: context.appThemeColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 20.h),
          _buildTextField(
            controller: _serialNumberController,
            label: loc.enterProductSerialNumber,
          ),
          SizedBox(height: 16.h),
          _buildTextField(
            controller: _productNameController,
            label: loc.searchByProductName,
          ),
          SizedBox(height: 16.h),
          _buildTextField(
            controller: _barcodeController,
            label: loc.enterBarcodeNumber,
            keyboardType: TextInputType.number,
          ),
          SizedBox(height: 16.h),
          if (widget.categories != null && widget.categories!.isNotEmpty) ...[
            _buildCategoryDropdown(widget.categories!),
            SizedBox(height: 20.h),
          ] else
            SizedBox(height: 20.h),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _handleSearch,
                  icon: Icon(Icons.search, size: 20.sp),
                  label: Text(loc.search),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: context.appThemeColors.textPrimary,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _handleReset,
                  icon: Icon(Icons.refresh, size: 20.sp),
                  label: Text(loc.reset),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: context.appThemeColors.textPrimary,
                    side: BorderSide(color: context.appThemeColors.border),
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(color: context.appThemeColors.textPrimary),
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
      ),
    );
  }

  Widget _buildCategoryDropdown(List<String> categories) {
    final loc = LocalizationProvider.localizationsOf(context);
    final allText = loc.allCategories;
    return Container(
      decoration: BoxDecoration(
        color: context.appThemeColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.appThemeColors.border),
      ),
      child: DropdownButtonFormField<String>(
        value: _selectedCategory,
        decoration: InputDecoration(
          labelText: loc.selectCategory,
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
        hint: Text(loc.selectCategory),
        dropdownColor: context.appThemeColors.surface,
        style: TextStyle(color: context.appThemeColors.textPrimary),
        items: [
          DropdownMenuItem<String>(
            value: allText,
            child: Text(allText),
          ),
          ...categories
              .where((c) => c != allText)
              .map(
                (String category) => DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                ),
              ),
        ],
        onChanged: (String? newValue) {
          if (newValue != null) {
            setState(() => _selectedCategory = newValue);
          }
        },
      ),
    );
  }
}
