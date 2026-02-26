import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A lightweight, reusable entry animation for list items.
///
/// Usage:
/// - Wrap list/card widgets with [AnimatedListItem] and pass a stable index.
/// - Keeps animations cheap (no controllers) and purely visual.
class AnimatedListItem extends StatelessWidget {
  const AnimatedListItem({
    super.key,
    required this.index,
    required this.child,
    this.delayFactor = 40,
    this.baseDurationMs = 260,
    this.verticalOffset = 16,
  });

  /// Zero‑based index of the item in the list.
  final int index;

  /// The widget to animate in.
  final Widget child;

  /// Additional delay per item (in milliseconds).
  final int delayFactor;

  /// Base animation duration (in milliseconds).
  final int baseDurationMs;

  /// The starting vertical offset in logical pixels.
  final double verticalOffset;

  @override
  Widget build(BuildContext context) {
    // Clamp duration so very long lists don't become too slow.
    final totalDurationMs = (baseDurationMs + (index * delayFactor))
        .clamp(baseDurationMs, baseDurationMs + 400);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 1, end: 0),
      duration: Duration(milliseconds: totalDurationMs),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        final dy = verticalOffset.h * value;
        final opacity = (1 - value).clamp(0.0, 1.0);

        return Transform.translate(
          offset: Offset(0, dy),
          child: Opacity(
            opacity: opacity,
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

