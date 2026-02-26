import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../core/localization/localization_provider.dart';

class InvoiceSearchFilterWidget extends StatefulWidget {
  final Function(
    String referenceNumber,
    String clientName,
    String? status,
    double? minValue,
    double? maxValue,
    DateTime? startDate,
    DateTime? endDate,
  )?
  onSearch;
  final VoidCallback? onReset;

  const InvoiceSearchFilterWidget({super.key, this.onSearch, this.onReset});

  @override
  State<InvoiceSearchFilterWidget> createState() =>
      _InvoiceSearchFilterWidgetState();
}

class _InvoiceSearchFilterWidgetState extends State<InvoiceSearchFilterWidget> {
  final TextEditingController _referenceController = TextEditingController();
  final TextEditingController _clientNameController = TextEditingController();
  final TextEditingController _minValueController = TextEditingController();
  final TextEditingController _maxValueController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();

  String? _selectedStatus;
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void dispose() {
    _referenceController.dispose();
    _clientNameController.dispose();
    _minValueController.dispose();
    _maxValueController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStartDate
          ? (_startDate ?? DateTime.now())
          : (_endDate ?? DateTime.now()),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: AppColors.secondary,
              onPrimary: context.appThemeColors.textPrimary,
              surface: context.appThemeColors.surface,
              onSurface: context.appThemeColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
          _startDateController.text =
              '${picked.month.toString().padLeft(2, '0')}/${picked.day.toString().padLeft(2, '0')}/${picked.year}';
        } else {
          _endDate = picked;
          _endDateController.text =
              '${picked.month.toString().padLeft(2, '0')}/${picked.day.toString().padLeft(2, '0')}/${picked.year}';
        }
      });
    }
  }

  void _handleSearch() {
    final minValue = _minValueController.text.isNotEmpty
        ? double.tryParse(_minValueController.text)
        : null;
    final maxValue = _maxValueController.text.isNotEmpty
        ? double.tryParse(_maxValueController.text)
        : null;
    widget.onSearch?.call(
      _referenceController.text,
      _clientNameController.text,
      _selectedStatus,
      minValue,
      maxValue,
      _startDate,
      _endDate,
    );
  }

  void _handleReset() {
    setState(() {
      _referenceController.clear();
      _clientNameController.clear();
      _minValueController.clear();
      _maxValueController.clear();
      _startDateController.clear();
      _endDateController.clear();
      _selectedStatus = null;
      _startDate = null;
      _endDate = null;
    });
    widget.onReset?.call();
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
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
            controller: _referenceController,
            label: loc.enterReferenceNumber,
          ),
          SizedBox(height: 12.w),
          _buildTextField(
            controller: _clientNameController,
            label: loc.enterClientName,
          ),
          SizedBox(height: 16.h),
          _buildStatusDropdown(),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: _buildNumberField(
                  controller: _minValueController,
                  label: loc.minValue,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildNumberField(
                  controller: _maxValueController,
                  label: loc.maxValue,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          // Date Fields
          Row(
            children: [
              Expanded(
                child: _buildDateField(
                  controller: _startDateController,
                  onTap: () => _selectDate(context, true),
                  label: loc.dateFormatPlaceholder,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildDateField(
                  controller: _endDateController,
                  onTap: () => _selectDate(context, false),
                  label: loc.dateFormatPlaceholder,
                ),
              ),
            ],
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
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
  }) {
    return TextField(
      controller: controller,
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

  Widget _buildStatusDropdown() {
    final loc = LocalizationProvider.localizationsOf(context);
    final options = <String?, String>{
      null: loc.allStatus,
      'paid': loc.paid,
      'pending': loc.pending,
      'draft': loc.draft,
    };
    return Container(
      decoration: BoxDecoration(
        color: context.appThemeColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.appThemeColors.border),
      ),
      child: DropdownButtonFormField<String?>(
        value: options.containsKey(_selectedStatus) ? _selectedStatus : null,
        decoration: InputDecoration(
          labelText: loc.allStatus,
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
        items: options.entries
            .map<DropdownMenuItem<String?>>(
              (e) =>
                  DropdownMenuItem<String?>(value: e.key, child: Text(e.value)),
            )
            .toList(),
        onChanged: (String? newValue) {
          setState(() {
            _selectedStatus = newValue;
          });
        },
      ),
    );
  }

  Widget _buildNumberField({
    required TextEditingController controller,
    required String label,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
      ],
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

  Widget _buildDateField({
    required TextEditingController controller,
    required VoidCallback onTap,
    required String label,
  }) {
    return TextField(
      controller: controller,
      readOnly: true,
      onTap: onTap,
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
        suffixIcon: Icon(
          Icons.calendar_today,
          size: 20.sp,
          color: context.appThemeColors.textSecondary,
        ),
      ),
    );
  }
}
