import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

enum WsBannerType { info, success, warning, error }

/// Accessible status/feedback banner that communicates meaning with
/// an icon, clear text label, and color (never relying on color alone).
class WsStatusBanner extends StatelessWidget {
  const WsStatusBanner({
    super.key,
    required this.type,
    required this.message,
    this.title,
  });

  final WsBannerType type;
  final String message;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (IconData icon, Color color, String defaultTitle) = switch (type) {
      WsBannerType.info => (
          Icons.info_outline_rounded,
          AppColors.info,
          'Information',
        ),
      WsBannerType.success => (
          Icons.check_circle_outline_rounded,
          AppColors.success,
          'Success',
        ),
      WsBannerType.warning => (
          Icons.warning_amber_rounded,
          AppColors.warning,
          'Please Note',
        ),
      WsBannerType.error => (
          Icons.error_outline_rounded,
          AppColors.error,
          'Something went wrong',
        ),
    };

    return Semantics(
      liveRegion: type == WsBannerType.error || type == WsBannerType.warning,
      container: true,
      label: '${title ?? defaultTitle}: $message',
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(color: color.withValues(alpha: 0.45)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: AppSpacing.iconMd),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title ?? defaultTitle,
                    style: theme.textTheme.labelLarge?.copyWith(color: color),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Ensures any custom interactive control meets Material's 48×48dp minimum target.
class WsAccessibleTouchTarget extends StatelessWidget {
  const WsAccessibleTouchTarget({
    super.key,
    required this.child,
    required this.semanticLabel,
    this.onTap,
  });

  final Widget child;
  final String semanticLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: onTap != null,
      label: semanticLabel,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          child: Center(child: child),
        ),
      ),
    );
  }
}
