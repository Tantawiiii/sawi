import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constant/app_colors.dart';
import '../../../../../../core/localization/localization_provider.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';

class TwoFactorAuthenticationSectionWidget extends StatelessWidget {
  const TwoFactorAuthenticationSectionWidget({
    super.key,
    required this.currentPasswordController,
    required this.sixDigitCodeController,
    required this.showCurrentPassword,
    required this.is2FAEnabled,
    required this.onToggleCurrentPasswordVisibility,
    required this.onEnable2FA,
    required this.onDisable2FA,
  });

  final TextEditingController currentPasswordController;
  final TextEditingController sixDigitCodeController;
  final bool showCurrentPassword;
  final bool is2FAEnabled;
  final VoidCallback onToggleCurrentPasswordVisibility;
  final VoidCallback onEnable2FA;
  final VoidCallback onDisable2FA;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.appThemeColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.appThemeColors.border.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Icons.security,
                  color: AppColors.secondary,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                '(${LocalizationProvider.localizationsOf(context).twoFactorAuthentication})',
                style: TextStyle(
                  color: context.appThemeColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          _buildQRCodeSection(context),
          SizedBox(height: 20.h),
          _buildConfirmSection(context),
          SizedBox(height: 24.h),
          _buildCurrentPasswordField(context),
          SizedBox(height: 16.h),
          _buildSixDigitCodeField(context),
          SizedBox(height: 24.h),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildQRCodeSection(BuildContext context) {
    final c = context.appThemeColors;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: AppColors.secondary.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: AppColors.secondary.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 20.h),
              Text(
                LocalizationProvider.localizationsOf(context).scanQrCode,
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              Container(
                width: 200.w,
                height: 200.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: CustomPaint(
                    size: Size(180.w, 180.w),
                    painter: QRCodePainter(),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
        Positioned(
          top: -12.h,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '1',
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmSection(BuildContext context) {
    final c = context.appThemeColors;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: AppColors.secondary.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: AppColors.secondary.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 20.h),
              Text(
                LocalizationProvider.localizationsOf(context).confirmYour2FACode,
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              Icon(
                Icons.check_circle,
                color: AppColors.secondary,
                size: 64.sp,
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
        Positioned(
          top: -12.h,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '2',
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCurrentPasswordField(BuildContext context) {
    final c = context.appThemeColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocalizationProvider.localizationsOf(context).currentPassword,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: currentPasswordController,
          obscureText: !showCurrentPassword,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: LocalizationProvider.localizationsOf(context).enterCurrentPasswordHint,
            hintStyle: TextStyle(
              color: c.textTertiary,
              fontSize: 15.sp,
            ),
            filled: true,
            fillColor: c.surfaceVariant,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: c.border, width: 1.5),
              borderRadius: BorderRadius.circular(14.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(14.r),
            ),
            suffixIcon: IconButton(
              icon: Icon(
                showCurrentPassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: c.textSecondary,
                size: 20.sp,
              ),
              onPressed: onToggleCurrentPasswordVisibility,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSixDigitCodeField(BuildContext context) {
    final c = context.appThemeColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocalizationProvider.localizationsOf(context).application6DigitCode,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: sixDigitCodeController,
          keyboardType: TextInputType.number,
          maxLength: 6,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: LocalizationProvider.localizationsOf(context).enterThe6DigitCodeFromApp,
            hintStyle: TextStyle(
              color: c.textTertiary,
              fontSize: 15.sp,
            ),
            filled: true,
            fillColor: c.surfaceVariant,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: c.border, width: 1.5),
              borderRadius: BorderRadius.circular(14.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(14.r),
            ),
            counterText: '',
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    final c = context.appThemeColors;
    return Column(
      children: [
        OutlinedButton(
          onPressed: onDisable2FA,
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            side: BorderSide(color: c.border, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            backgroundColor: c.surfaceVariant,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_outline, color: c.textSecondary, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                LocalizationProvider.localizationsOf(context).disable2FAAuthentication,
                style: TextStyle(
                  color: c.textSecondary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        ElevatedButton(
          onPressed: onEnable2FA,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            backgroundColor: AppColors.secondary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock, color: c.textPrimary, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                LocalizationProvider.localizationsOf(context).enable2FAAuthentication,
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class QRCodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final squareSize = size.width / 25;
    final random = 42; // Seed for consistent pattern

    // Draw QR code pattern (simplified)
    for (int y = 0; y < 25; y++) {
      for (int x = 0; x < 25; x++) {
        // Create a pattern that looks like a QR code
        final value = (x * y + random) % 3;
        if (value == 0 || (x < 3 && y < 3) || (x >= 22 && y < 3) || (x < 3 && y >= 22)) {
          canvas.drawRect(
            Rect.fromLTWH(
              x * squareSize,
              y * squareSize,
              squareSize,
              squareSize,
            ),
            paint,
          );
        }
      }
    }

    // Draw center square (finder pattern)
    final centerSize = squareSize * 7;
    final centerX = (size.width - centerSize) / 2;
    final centerY = (size.height - centerSize) / 2;
    
    // Outer square
    canvas.drawRect(
      Rect.fromLTWH(centerX, centerY, centerSize, centerSize),
      paint,
    );
    
    // Inner white square
    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(
        centerX + squareSize * 1.5,
        centerY + squareSize * 1.5,
        squareSize * 4,
        squareSize * 4,
      ),
      whitePaint,
    );
    
    // Center black square
    canvas.drawRect(
      Rect.fromLTWH(
        centerX + squareSize * 2.5,
        centerY + squareSize * 2.5,
        squareSize * 2,
        squareSize * 2,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

