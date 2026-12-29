import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

/// Material 3 window size classes for responsive Android layouts.
enum WindowSizeClass { compact, medium, expanded }

class Responsive {
  const Responsive._();

  static const double mediumBreakpoint = 600;
  static const double expandedBreakpoint = 840;
  static const double maxContentWidth = 960;

  static WindowSizeClass sizeClassOf(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= expandedBreakpoint) return WindowSizeClass.expanded;
    if (width >= mediumBreakpoint) return WindowSizeClass.medium;
    return WindowSizeClass.compact;
  }

  static bool isCompact(BuildContext context) =>
      sizeClassOf(context) == WindowSizeClass.compact;

  static bool isLandscape(BuildContext context) =>
      MediaQuery.orientationOf(context) == Orientation.landscape;

  static EdgeInsets contentPadding(BuildContext context) {
    return switch (sizeClassOf(context)) {
      WindowSizeClass.compact => const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
      WindowSizeClass.medium => const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.lg,
        ),
      WindowSizeClass.expanded => const EdgeInsets.symmetric(
          horizontal: AppSpacing.xxl,
          vertical: AppSpacing.xl,
        ),
    };
  }

  static int gridColumnCount(BuildContext context) {
    return switch (sizeClassOf(context)) {
      WindowSizeClass.compact => isLandscape(context) ? 2 : 1,
      WindowSizeClass.medium => 2,
      WindowSizeClass.expanded => 3,
    };
  }
}
