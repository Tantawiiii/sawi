import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/constant/app_texts.dart';
import '../../../../../../core/localization/localization_provider.dart';
import '../../../../../../core/localization/localization_service.dart';
import '../../../../../../core/di/inject.dart' as di;
import '../../../../../../core/utils/toast_utils.dart';
import '../../models/unit_measure_model.dart';
import '../../repository/product_settings_repository.dart';

class AddUnitMeasureDialog extends StatefulWidget {
  const AddUnitMeasureDialog({
    super.key,
    this.initial,
    required this.onSaved,
  });

  final UnitMeasureModel? initial;
  final ValueChanged<UnitMeasureModel> onSaved;

  bool get isEdit => initial != null;

  @override
  State<AddUnitMeasureDialog> createState() => _AddUnitMeasureDialogState();
}

class _AddUnitMeasureDialogState extends State<AddUnitMeasureDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameEnController;
  late final TextEditingController _nameArController;

  late final RegExp _englishRegex;
  late final RegExp _arabicRegex;

  @override
  void initState() {
    super.initState();
    _nameEnController =
        TextEditingController(text: widget.initial?.nameEn ?? '');
    _nameArController =
        TextEditingController(text: widget.initial?.nameAr ?? '');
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
      UnitMeasureModel result;
      if (widget.isEdit) {
        result = await repo.updateUnitMeasure(
          id: widget.initial!.id,
          lang: lang,
          nameEn: nameEn,
          nameAr: nameAr,
        );
      } else {
        result = await repo.createUnitMeasure(
          lang: lang,
          nameEn: nameEn,
          nameAr: nameAr,
        );
      }

      if (!mounted) return;
      widget.onSaved(result);
      Navigator.of(context).pop();
      context.showSuccessToast(
        LocalizationProvider.localizationsOf(context).productUpdatedSuccessfully,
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
        loc.unitMeasures,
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
            widget.isEdit ? loc.update : loc.create,
            style: const TextStyle(color: AppColors.secondary),
          ),
        ),
      ],
    );
  }
}

