import 'dart:ui';

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:sawi/core/theme/app_theme_colors.dart';

class LiquidGlassButton extends StatelessWidget {
  const LiquidGlassButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.isLoading = false,
    this.width,
    this.height,
    this.borderRadius,
    this.foregroundColor,
    this.leadingIcon,
    this.leadingSvgAsset,
  }) : assert(
         leadingIcon == null || leadingSvgAsset == null,
         'Cannot provide both leadingIcon and leadingSvgAsset',
       );

  final String title;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double? width;
  final double? height;
  final double? borderRadius;
  final Color? foregroundColor;
  final IconData? leadingIcon;
  final String? leadingSvgAsset;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;
    final effectiveForegroundColor = foregroundColor ?? context.appThemeColors.textPrimary;
    final effectiveHeight = height ?? 56.h;
    final effectiveBorderRadius = borderRadius ?? 16.r;

    Widget buttonContent = Container(
      height: effectiveHeight,
      width: width,
      padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 14.h),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.appThemeColors.surfaceVariant.withOpacity(0.6),
        borderRadius: BorderRadius.circular(effectiveBorderRadius),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
        boxShadow: isEnabled
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(effectiveBorderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            // decoration: BoxDecoration(
            //   gradient: LinearGradient(
            //     begin: Alignment.topLeft,
            //     end: Alignment.bottomRight,
            //     colors: [
            //       Colors.white.withOpacity(0.1),
            //       Colors.white.withOpacity(0.05),
            //     ],
            //   ),
            // ),
            child: isLoading
                ? SizedBox(
                    height: 24.h,
                    width: 24.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        effectiveForegroundColor,
                      ),
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (leadingIcon != null || leadingSvgAsset != null) ...[
                        leadingSvgAsset != null
                            ? SvgPicture.asset(
                                leadingSvgAsset!,
                                width: 20.w,
                                height: 20.h,
                                colorFilter: ColorFilter.mode(
                                  effectiveForegroundColor,
                                  BlendMode.srcIn,
                                ),
                              )
                            : Icon(
                                leadingIcon,
                                color: effectiveForegroundColor,
                                size: 20.sp,
                              ),
                        SizedBox(width: 8.w),
                      ],
                      Text(
                        title,
                        style: TextStyle(
                          color: effectiveForegroundColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );

    return Bounce(
      onTap: isEnabled ? onPressed : null,
      duration: const Duration(milliseconds: 120),
      child: buttonContent,
    );
  }
}
