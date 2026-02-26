import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';
import '../../../../../../core/localization/localization_service.dart';
import '../../../../../../core/di/inject.dart' as di;
import '../../repository/product_settings_repository.dart';
import '../../models/product_type_model.dart';
import '../../../../../../core/utils/toast_utils.dart';

class AddProductTypeDialog extends StatefulWidget {
  const AddProductTypeDialog({
    super.key,
    required this.onCreated,
  });

  final ValueChanged<ProductTypeModel> onCreated;

  @override
  State<AddProductTypeDialog> createState() => _AddProductTypeDialogState();
}

class _AddProductTypeDialogState extends State<AddProductTypeDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameEnController = TextEditingController();
  final _nameArController = TextEditingController();
  bool _isActive = true;

  late final RegExp _englishRegex;
  late final RegExp _arabicRegex;

  @override
  void initState() {
    super.initState();
    _englishRegex = RegExp(r'^[A-Za-z0-9\s]+$');
    _arabicRegex = RegExp(r'^[\u0600-\u06FF0-9\s]+$');
  }

  @override
  void dispose() {
    _nameEnController.dispose();
    _nameArController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    final repo = di.sl<ProductSettingsRepository>();
    final lang = di.sl<LocalizationService>().currentLanguageCode;
    final nameEn = _nameEnController.text.trim();
    final nameAr = _nameArController.text.trim();

    try {
      final created = await repo.createProductType(
        lang: lang,
        nameEn: nameEn,
        nameAr: nameAr,
        isActive: _isActive,
      );

      if (!mounted) return;
      widget.onCreated(created);
      Navigator.of(context).pop();
      context.showSuccessToast(
        LocalizationProvider.localizationsOf(context)
            .productUpdatedSuccessfully,
      );
    } catch (e) {
      if (!mounted) return;
      context.showErrorToast(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationProvider.localizationsOf(context);

    return AlertDialog(
      insetPadding: EdgeInsets.all(14),
      backgroundColor: context.appThemeColors.surface,
      title: Text(
        loc.productTypes,
        style: TextStyle(
          color: context.appThemeColors.textPrimary,
          fontSize: 16.sp,
        ),
      ),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameEnController,
                decoration: InputDecoration(
                  labelText: loc.nameEnglish,
                ),
                maxLength: 255,
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) {
                    return loc.pleaseEnterProductNameEnglish;
                  }
                  if (text.length > 255) {
                    return loc.nameMustBeLessThan255;
                  }
                  if (!_englishRegex.hasMatch(text)) {
                    return loc.invalidEnglishName;
                  }
                  return null;
                },
              ),
              SizedBox(height: 12.h),
              TextFormField(
                controller: _nameArController,
                decoration: InputDecoration(
                  labelText: loc.nameArabic,
                ),
                maxLength: 255,
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) {
                    return loc.pleaseEnterProductNameArabic;
                  }
                  if (text.length > 255) {
                    return loc.nameMustBeLessThan255;
                  }
                  if (!_arabicRegex.hasMatch(text)) {
                    return loc.invalidArabicName;
                  }
                  return null;
                },
              ),
              SizedBox(height: 12.h),
              SwitchListTile(
                value: _isActive,
                onChanged: (value) {
                  setState(() {
                    _isActive = value;
                  });
                },
                title: Text(
                  loc.isActive,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                  ),
                ),
                activeColor: AppColors.secondary,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            loc.cancel,
            style: TextStyle(
              color: context.appThemeColors.textSecondary,
            ),
          ),
        ),
        TextButton(
          onPressed: _handleSubmit,
          child: Text(
            loc.create,
            style: const TextStyle(color: AppColors.secondary),
          ),
        ),
      ],
    );
  }
}

