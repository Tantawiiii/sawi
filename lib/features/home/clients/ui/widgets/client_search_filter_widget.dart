import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import '../../../../../core/extensions/string_validation_extension.dart';
import '../../../../../core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';

class ClientSearchFilterWidget extends StatefulWidget {
  final Function(
    String companyName,
    String referenceNumber,
    String email,
    String phone,
    String taxNumber,
    String clientName,
  )?
  onSearch;
  final VoidCallback? onReset;

  const ClientSearchFilterWidget({super.key, this.onSearch, this.onReset});

  @override
  State<ClientSearchFilterWidget> createState() =>
      _ClientSearchFilterWidgetState();
}

class _ClientSearchFilterWidgetState extends State<ClientSearchFilterWidget> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _referenceNumberController =
      TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _taxNumberController = TextEditingController();
  final TextEditingController _clientNameController = TextEditingController();

  @override
  void dispose() {
    _companyNameController.dispose();
    _referenceNumberController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _taxNumberController.dispose();
    _clientNameController.dispose();
    super.dispose();
  }

  void _handleSearch() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSearch?.call(
      _companyNameController.text,
      _referenceNumberController.text,
      _emailController.text,
      _phoneController.text,
      _taxNumberController.text,
      _clientNameController.text,
    );
  }

  void _handleReset() {
    setState(() {
      _companyNameController.clear();
      _referenceNumberController.clear();
      _emailController.clear();
      _phoneController.clear();
      _taxNumberController.clear();
      _clientNameController.clear();
    });
    widget.onReset?.call();
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.appThemeColors.border.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                loc.searchAndFilter,
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              // if (_getActiveFilterCount() > 0)
              //   Container(
              //     padding: EdgeInsets.symmetric(
              //       horizontal: 10.w,
              //       vertical: 4.h,
              //     ),
              //     decoration: BoxDecoration(
              //       color: AppColors.secondary,
              //       borderRadius: BorderRadius.circular(12.r),
              //     ),
              //     child: Text(
              //       '${_getActiveFilterCount()} ${loc.active}',
              //       style: TextStyle(
              //         color: context.appThemeColors.textPrimary,
              //         fontSize: 12.sp,
              //         fontWeight: FontWeight.w600,
              //       ),
              //     ),
              //   ),
            ],
          ),
          SizedBox(height: 20.h),
          _buildTextField(
            controller: _companyNameController,
            label: loc.typeLegalNameOfCompany,
          ),
          SizedBox(height: 16.h),
          _buildTextField(
            controller: _clientNameController,
            label: loc.enterClientName,
          ),
          SizedBox(height: 16.h),
          _buildTextField(
            controller: _referenceNumberController,
            label: loc.enterClientReferenceNumber,
          ),
          SizedBox(height: 16.h),
          _buildTextField(
            controller: _emailController,
            label: loc.email,
            keyboardType: TextInputType.emailAddress,
            hintText: loc.emailHint,
            validator: (value) {
              if (value != null && value.isNotEmpty && !value.isValidEmail) {
                return loc.invalidEmail;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          _buildTextField(
            controller: _phoneController,
            label: loc.phone,
            keyboardType: TextInputType.phone,
            hintText: loc.telephoneNumberHint,
            validator: (value) {
              if (value != null && value.isNotEmpty && !value.isValidPhone) {
                return loc.invalidPhone;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          _buildTextField(
            controller: _taxNumberController,
            label: loc.enterClientsTaxNumber,
            keyboardType: TextInputType.number,
          ),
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
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType? keyboardType,
    String? hintText,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      style: TextStyle(color: context.appThemeColors.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        labelStyle: TextStyle(color: context.appThemeColors.textTertiary),
        hintStyle: TextStyle(color: context.appThemeColors.textTertiary),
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
      ),
    );
  }

  int _getActiveFilterCount() {
    int count = 0;
    if (_companyNameController.text.isNotEmpty) count++;
    if (_referenceNumberController.text.isNotEmpty) count++;
    if (_emailController.text.isNotEmpty) count++;
    if (_phoneController.text.isNotEmpty) count++;
    if (_taxNumberController.text.isNotEmpty) count++;
    if (_clientNameController.text.isNotEmpty) count++;
    return count;
  }
}
