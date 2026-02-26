import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constant/app_assets.dart';
import '../../core/di/inject.dart' as di;
import '../../core/routing/app_routes.dart';
import '../../core/services/storage_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 2200),
      vsync: this,
    );

    _controller.forward();
    Timer(const Duration(milliseconds: 4200), _goNext);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goNext() {
    if (!mounted) return;

    final storageService = di.sl<StorageService>();
    final token = storageService.getAccessToken();

    final route = token != null && token.isNotEmpty
        ? AppRoutes.home
        : AppRoutes.onboarding;

    Navigator.of(context).pushReplacementNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          double yOffset = 0.0;
          double scale = 1.0;

          final value = _controller.value;

          if (value <= 0.3) {
            double progress = value / 0.3;
            yOffset = screenHeight * 0.3 * (1.0 - progress);
            scale = 0.3 + (progress * 0.4);
          } else if (value <= 0.7) {
            double progress = (value - 0.3) / 0.4;
            yOffset = 0.0;
            scale = 0.7 + (progress * 0.5);
          }

          return SizedBox(
            width: screenWidth,
            height: screenHeight,
            child: Transform.translate(
              offset: Offset(0, yOffset),
              child: Transform.scale(
                scale: scale,
                child: Center(
                  child: Image.asset(AppAssets.sawiLogo, fit: BoxFit.contain),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
