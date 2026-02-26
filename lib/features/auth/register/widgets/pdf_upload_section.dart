import 'dart:io';

import 'package:bounce/bounce.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../../core/localization/localization_provider.dart';

class PdfUploadSection extends StatelessWidget {
  const PdfUploadSection({
    super.key,
    required this.selectedFile,
    required this.onPickFile,
    required this.onRemoveFile,
  });

  final File? selectedFile;
  final Function(File?) onPickFile;
  final VoidCallback onRemoveFile;

  Future<void> _pickPdfFile(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      allowMultiple: false,
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final fileSizeInMB = await file.length() / (1024 * 1024);

      if (fileSizeInMB > 5) {
        final localizations = LocalizationProvider.localizationsOf(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(localizations.fileSizeTooLarge),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      onPickFile(file);
    } else {
      onPickFile(null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = LocalizationProvider.localizationsOf(context);
    
    return Bounce(
      onTap: () => _pickPdfFile(context),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 32.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: context.appThemeColors.surfaceVariant,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: selectedFile != null
                ? AppColors.primary
                : context.appThemeColors.border.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: selectedFile != null
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.description,
                    color: AppColors.primary,
                    size: 24.sp,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      selectedFile!.path.split('/').last,
                      style: TextStyle(
                        color: context.appThemeColors.textPrimary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Bounce(
                    onTap: onRemoveFile,
                    child: Container(
                      padding: EdgeInsets.all(4.w),
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close,
                        color: AppColors.error,
                        size: 18.sp,
                      ),
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.upload_file,
                    color: context.appThemeColors.textSecondary,
                    size: 48.sp,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    localizations.clickToUploadOrDragDrop,
                    style: TextStyle(
                      color: context.appThemeColors.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
      ),
    );
  }
}
