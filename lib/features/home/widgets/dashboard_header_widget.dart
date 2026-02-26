import 'package:bounce/bounce.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constant/app_assets.dart';
import '../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../../../core/utils/storage_url_helper.dart';
import '../../../features/auth/login/models/company_user_model.dart';

class DashboardHeaderWidget extends StatelessWidget {
  final CompanyUserModel? user;
  final VoidCallback? onMenuTap;
  final VoidCallback? onProfileTap;

  const DashboardHeaderWidget({
    super.key,
    required this.user,
    this.onMenuTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    final profileImageUrl = user?.getImageUrl();
    final companyLogoUrl = StorageUrlHelper.getStorageUrl(user?.company?.logo);
    final imageUrl = profileImageUrl ?? companyLogoUrl;
    print('header imageUrl: $imageUrl');
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: Icon(Icons.menu, color: context.appThemeColors.textPrimary, size: 28.r),
            onPressed: onMenuTap ?? () {},
          ),
          Center(child: Image.asset(AppAssets.sawiLogo, width: 110)),
          Bounce(onTap: onProfileTap, child: _buildAvatar(context, imageUrl)),
        ],
      ),
    );
  }

  Widget _buildAvatar(BuildContext context, String? imageUrl) {
    final double size = 28.w;
    final c = context.appThemeColors;

    if (imageUrl == null || imageUrl.isEmpty) {
      return CircleAvatar(
        radius: 48,
        backgroundColor: c.surface,
        backgroundImage: const AssetImage(AppAssets.welcomeBackLogin),
      );
    }

    return CircleAvatar(
      radius: size,
      backgroundColor: c.surface,
      child: ClipOval(
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          width: 38,
          height: 38,
          fit: BoxFit.cover,
          placeholder: (_, __) => Container(
            width: size,
            height: size,
            color: c.surfaceVariant,
            child: const Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            ),
          ),
          errorWidget: (_, __, ___) {
            return Image.asset(
              AppAssets.welcomeBackLogin,
              width: size,
              height: size,
              fit: BoxFit.cover,
            );
          },
        ),
      ),
    );
  }
}
