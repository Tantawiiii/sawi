import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constant/app_colors.dart';
import 'package:sawi/core/theme/app_theme_colors.dart';
import '../models/onboarding_page_data.dart';
import 'onboarding_card.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({
    super.key,
    required this.page,
    required this.pageIndex,
    required this.currentIndex,
  });

  final OnboardingPageData page;
  final int pageIndex;
  final int currentIndex;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOut,
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutCubic,
      ),
    );

    if (widget.pageIndex == widget.currentIndex) {
      _animationController.forward();
    }
  }

  @override
  void didUpdateWidget(OnboardingPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentIndex == widget.pageIndex &&
        oldWidget.currentIndex != widget.pageIndex) {
      _animationController.forward(from: 0.0);
    } else if (widget.currentIndex != widget.pageIndex) {
      _animationController.reset();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.page.topTitle,
                  style: TextStyle(
                    color: context.appThemeColors.textPrimary,
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    height: 1.2,
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    widget.page.topHighlight,
                    style: TextStyle(
                      color: AppColors.secondary,
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 40.h),
            Expanded(
              child: Center(
                child: Image.asset(
                  widget.page.imagePath,
                  height: 280.h,
                  fit: BoxFit.contain,
                  cacheWidth: (MediaQuery.of(context).size.width * 2).toInt(),
                  filterQuality: FilterQuality.medium,
                ),
              ),
            ),
            SizedBox(height: 24.h),
            OnboardingCard(page: widget.page),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }
}
