import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';

/// Section title text for create/edit invoice forms.
class SectionTitleWidget extends StatelessWidget {
  const SectionTitleWidget({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: context.appThemeColors.textPrimary,
        fontSize: 18.sp,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
