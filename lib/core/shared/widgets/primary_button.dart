import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../constant/app_colors.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.isLoading = false,
    this.backgroundColor,
    this.foregroundColor,
    this.width,
    this.height,
    this.borderRadius,
    this.leadingIcon,
    this.leadingSvgAsset,
    this.trailingIcon,
    this.trailingSvgAsset,
  }) : assert(
         leadingIcon == null || leadingSvgAsset == null,
         'Cannot provide both leadingIcon and leadingSvgAsset',
       ),
       assert(
         trailingIcon == null || trailingSvgAsset == null,
         'Cannot provide both trailingIcon and trailingSvgAsset',
       );

  final String title;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? width;
  final double? height;
  final double? borderRadius;
  final IconData? leadingIcon;
  final String? leadingSvgAsset;
  final IconData? trailingIcon;
  final String? trailingSvgAsset;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;

    final effectiveBackgroundColor =
        backgroundColor ??
        (isEnabled ? null : AppColors.primary.withOpacity(0.3));
    final effectiveForegroundColor = foregroundColor ?? AppColors.textOnPrimary;
    final effectiveHeight = height ?? 56.h;
    final effectiveBorderRadius = borderRadius ?? 16.r;

    Widget buttonContent = Container(
      height: effectiveHeight,
      width: width,
      padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 14.h),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: isEnabled && backgroundColor == null
            ? AppColors.brandGradient
            : null,
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(effectiveBorderRadius),
        boxShadow: isEnabled
            ? [
                BoxShadow(
                  color: (effectiveBackgroundColor ?? AppColors.primary)
                      .withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                  spreadRadius: 1,
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 30,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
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
                if (trailingIcon != null || trailingSvgAsset != null) ...[
                  SizedBox(width: 8.w),
                  trailingSvgAsset != null
                      ? SvgPicture.asset(
                          trailingSvgAsset!,
                          width: 20.w,
                          height: 20.h,
                          colorFilter: ColorFilter.mode(
                            effectiveForegroundColor,
                            BlendMode.srcIn,
                          ),
                        )
                      : Icon(
                          trailingIcon,
                          color: effectiveForegroundColor,
                          size: 20.sp,
                        ),
                ],
              ],
            ),
    );

    return Bounce(
      onTap: isEnabled ? onPressed : null,
      duration: const Duration(milliseconds: 120),
      child: buttonContent,
    );
  }
}
